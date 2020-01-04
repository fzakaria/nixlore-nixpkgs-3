From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container can't run on redhat7: Unit not found.
Date: Sat, 04 Jan 2020 14:12:17 +0000
Message-ID: <76870.c570788587@nixpkgs.nixlore.dev>
In-Reply-To: <76870@nixpkgs.nixlore.dev>
References: <76870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76870#issuecomment-570788587
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The steps I used should work on other systemd systems.  It sounds like you're just missing container@.service.

There may be compatibility problems with older versions of systemd, but if we can work around them in `nixos-container` to support more distros, I think we should.

Let me know how it goes.
