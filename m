From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: Adjust version after disappearance of source package
Date: Fri, 25 Nov 2016 02:14:56 +0000
Message-ID: <20702.c262867551@nixpkgs.nixlore.dev>
In-Reply-To: <20702@nixpkgs.nixlore.dev>
References: <20702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20702#issuecomment-262867551
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, upgrade to 487, but I agree it makes sense to go with what upstream recommends.

This effectively reverts 473e5a425198123eacb013840f2c8e011b4de1d5

Also, please note that the contribution guidelines mandate that commits that change packages have subjects of the form `pkg-name: brief description`.
