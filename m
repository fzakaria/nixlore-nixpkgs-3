From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype crashes when using qt4 built with gcc5.3. qt4-xml-patterns needs to be factored out. (was: Skype crash when starting in 16.03-beta)
Date: Wed, 27 Apr 2016 21:19:54 +0000
Message-ID: <14234.c215232823@nixpkgs.nixlore.dev>
In-Reply-To: <14234@nixpkgs.nixlore.dev>
References: <14234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14234#issuecomment-215232823
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, http://lists.qt-project.org/pipermail/interest/2014-December/014397.html

> > - Can Qt4 really be built without using exceptions internally without
> >   side-effects on dependent software? 
> 
> Yes. All modules except for QtXmlPatterns (which was contributed code) compile 
> without exception support.
