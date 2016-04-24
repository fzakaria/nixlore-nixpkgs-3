From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsb-release: init at 1.4
Date: Sun, 24 Apr 2016 12:06:06 +0000
Message-ID: <14901.c213948054@nixpkgs.nixlore.dev>
In-Reply-To: <14901@nixpkgs.nixlore.dev>
References: <14901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14901#issuecomment-213948054
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra do you think it would be useful for us to add `/etc/nixos-release` to make us discoverable by `lsb-release` utility (as a non-LSB-compatible distribution)? (asking you because this falls into "core decision" of some kind in my head, albeit a small one) FWIW I don't know of anyone relying on LSB, but I suppose it can be popular in the enterprise world (which I haven't tapped into).
