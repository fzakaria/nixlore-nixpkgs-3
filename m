From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Tue, 05 Jun 2018 16:53:42 +0000
Message-ID: <41261.c394782733@nixpkgs.nixlore.dev>
In-Reply-To: <41261@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#issuecomment-394782733
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Maybe you could find some ideas in this commit https://github.com/nlewo/nixpkgs/commit/dbbf532be0e86a172c44911da9d391ff4c7a0ec8.

I've tryied to use it ( sudo ./result/bin/mn --test pingall) on my laptop but it failed (note i never used it and don't know too much about this).
It would be really nice to provide a test vm. I think this would not be so hard once we have a working `mininet` package. I could help you on this.
