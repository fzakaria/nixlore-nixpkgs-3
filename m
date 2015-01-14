From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fusermount suid wrapper not in PATH in builds
Date: Wed, 14 Jan 2015 16:38:06 +0000
Message-ID: <5654.c69945807@nixpkgs.nixlore.dev>
In-Reply-To: <5654@nixpkgs.nixlore.dev>
References: <5654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5654#issuecomment-69945807
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is mounting a filesystem in the first place. Whatever difficulties the whitelist may represent, it does already exist and is used for a similar purpose. I don't think using it to resolve this issue would represent any further security concern.
