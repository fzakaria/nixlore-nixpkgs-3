From: "lprndn" <lprndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontforge-gtk: Add support for libspiro.
Date: Sun, 12 Feb 2017 13:25:58 +0000
Message-ID: <22521.c279218420@nixpkgs.nixlore.dev>
In-Reply-To: <22521@nixpkgs.nixlore.dev>
References: <22521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22521#issuecomment-279218420
X-GitHub-Login: lprndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm `pdf2htmlEX`, which use `fontforge-gtk` as  a dependency, doesn't seem to build with the addition of libspiro. I'm just asking myself if it's really necessary to use `fontforge-gtk` instead of `fontforge` there. To my knowledge, it's a CLI tool and, after testing, it actually builds without problems with standard fontforge. What do you think?
