From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certificate-transparency: remove package
Date: Sun, 19 Jun 2016 20:57:46 +0000
Message-ID: <16308.c227019884@nixpkgs.nixlore.dev>
In-Reply-To: <16308@nixpkgs.nixlore.dev>
References: <16308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16308#issuecomment-227019884
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philandstuff yes; the idea would be to first mark it as broken, with the understanding that it'll be removed at some point. As far as I know, there's no proper deprecation/removal policy yet.

Now, as you point out, this has been broken at least since the previous release, with no bug reports, so it doesn't seem too likely that you'll break anything by simply removing it.
