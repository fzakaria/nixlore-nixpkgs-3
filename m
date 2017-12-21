From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: clarify package and module option naming
Date: Thu, 21 Dec 2017 18:31:03 +0000
Message-ID: <31668.c353423515@nixpkgs.nixlore.dev>
In-Reply-To: <31668@nixpkgs.nixlore.dev>
References: <31668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31668#issuecomment-353423515
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The quality that I optimize names for, and which I observe to be optimized for most often in Nixpkgs, is memorability: we choose the most natural name, the one we would type without looking it up online or searching through the list of available packages.  It would also be the one most frequently used in discussions about or issues of the project; the name of the directory we would choose to store some files related to the project.  Sometimes it differs from an official name in casing, but it does not differ in hyphens or underscores.  Note that upstreams themselves use different case in different official names, e.g. `Totem` in the documentation and `totem` as the name of the repository, which makes the rule "use whatever upstream has come up with" difficult to follow for a lot of projects with non-lowercase official names.  We definitely should be lowercasing the name if the repository name or the source archive name or any installed file or directory name is lowercased.  SkypeExport is very exceptional in that it has the same camel case name in the repository, the executable, and discussions, which is why it may not follow the rule of thumb that the name is always lowercased.
