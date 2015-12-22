From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] anki: add dependencies beautifulsoup and httplib2
Date: Tue, 22 Dec 2015 13:19:32 +0000
Message-ID: <11873.c166614354@nixpkgs.nixlore.dev>
In-Reply-To: <11873@nixpkgs.nixlore.dev>
References: <11873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11873#issuecomment-166614354
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I got a bit confused. It didn't work out of the box on my Debian box with Nix package manager but did work just fine on my NixOS box so my initial need to fix the package disappeared.

I did start looking at changing the Anki package to use the system libraries rather than the bundled ones (e.g., for the mentioned beautifulsoup and httplib2 mentioned) but that's a somewhat different issue and it'll take me a while longer to get to that since my immediate desperation disappeared :-)
