From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Upstream Dependencies are Offline or Their Declared hash Differs from Actual hash
Date: Sun, 22 Nov 2015 21:58:39 +0000
Message-ID: <11177.c158806552@nixpkgs.nixlore.dev>
In-Reply-To: <11177@nixpkgs.nixlore.dev>
References: <11177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11177#issuecomment-158806552
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank You for the binary cache related reply. I gather that the Nix manual section that talks about channels is then out of date. Is there any way to contribute documentation without using DocBook? To put it directly, editing some archaic, custom semantics based, XML and setting up a  complex development environment just to write structured text with image based illustrations and links is a waste of my time, so DocBook is certainly not an option for me. LaTeX is acceptable, because I can edit that with a plain text editor and see the generated PDF or DVI with a single console command. The [GNU TeXmacs](http://www.texmacs.org/tmweb/home/welcome.en.html) is also attractive.

The way I remember the discussion from the Nix mailing list, people wanted to kill the wiki, because uninformed contributers write uninformed claims there. They also wanted to keep the documentation "near the source". The [Fossil](http://fossil-scm.org/) places the whole central repository, bugtrack, wiki with all its history, code submissions with all the history, users-and-passwords to a single file. It is also possible to "clone" the Fossil repository so that it contains everything public, but lacks the info about users and passwords. The "clone" can be placed to the documentation folder of the Nix package manager and the [Fossil](http://fossil-scm.org/) is actually really stable, compiles to a single binary that can be hosted as a CGI-script or it can be run as a wiki-serving-web-server on localhost by giving the "clone" as one of its console arguments. As a matter of fact, I even host a [separate Fossil repository](http://business.softf1.com/flaws/en/)_(You might try "raudrohi", "sirel", "kibuvits")_ for all of my open source projects and client projects and at the end of the client project I give the client a copy of the Fossil repository file that contains all bug reports (with history), wiki (with history), central code repository, etc. That is to say, the Fossil is really great and might be a solution for the Nix documentation project. If people would just accept it.
