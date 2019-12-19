From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Thu, 19 Dec 2019 14:19:34 +0000
Message-ID: <74619.c567508065@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-567508065
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That I would not say. It is a community project, and so whether something
functions depends on whether there are people putting in effort to keep it
working.

Great.  Do you have suggestions about how I can most effectively direct my efforts towards a particular set of Python packages?  Should I add myself as a maintainer to packages that I am interested in?  Do listed maintainers get a chance to update packages before they're disabled due to being broken by other changes?  Or is there some other workflow?  I'm happy to read through some contribution documentation on this topic, if you can refer me to it.  I haven't come across anything that goes into relevant specifies about how the Python part of Nixpkgs is maintained in my reading so far.

> For what it's worth I can't wait until I don't have to support python2 anymore either. The sage switch is underway.

Me too!  I have been working to get away from Python 2 for years now.  I'm sure everyone is aware of what a huge undertaking this can be for folks who are more than hobbiests with a handful of simple scripts.  My current ongoing interest in Python 2 is driven by a 70k+ LOC project that was written before Python 3 ever existed and has been maintained exclusively through volunteer efforts since the company that original wrote it went out of business (and generously open sourced their work instead of condemning it to the garbage heap of failed proprietary projects).  There's only so fast a small community of volunteers can make progress on the porting effort.  I will be ecstatic when we can leave Python 2 behind ... but we're just not there yet.
