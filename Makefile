# Name: Your Name or Group name
# Email: email address(es)
# Sample Makefile


# This is a Gnu compatible Makefile.  You can read the documentation online by searching Gnu Make
# All coding projects must include a similar Makefile, named "Makefile".  See submission guidelines

STD=-std=c++20
OPT=-g
CXXFLAGS=${STD} ${OPT}
CFLAGS=${OPT}

%.o: %.cxx
	$(CXX) -c $(CXXFLAGS) $<

%.o: %.cpp
	$(CXX) -c $(CXXFLAGS) $<


SRCS=sample.cxx samplemain.cxx
OBJS=$(SRCS:.cxx=.o)
ALL=coen_sample

all: $(ALL)

coen_sample:	$(OBJS)
	$(CXX) -o $@ $(CXXFLAGS) $+

clean:
	/bin/rm -f $(OBJS) $(ALL)
	/bin/rm -rf $(ALL:=.dSYM)

depend: $(SRCS)
	TMP=`mktemp -p .`; export TMP; \
	sed -e '/^# DEPENDENTS/,$$d' Makefile > $$TMP; \
	echo '# DEPENDENTS' >> $$TMP; \
	$(CXX) -MM $+ >> $$TMP; \
	/bin/mv -f $$TMP Makefile

# DEPENDENTS
sample.o: sample.cxx sample.h
samplemain.o: samplemain.cxx sample.h
