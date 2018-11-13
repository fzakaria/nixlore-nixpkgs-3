From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override glibc with a patch for a specific package?
Date: Tue, 13 Nov 2018 22:38:32 +0000
Message-ID: <50329.c438465578@nixpkgs.nixlore.dev>
In-Reply-To: <50329@nixpkgs.nixlore.dev>
References: <50329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50329#issuecomment-438465578
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should be able to do this with stdenvOverrides

@matthewbauer I'm not familiar with that, how do I do it? Do I stick `stdenvOverrides` somewhere like I do with `config.packageOverrides`?

(mass rebuild is OK to me, since it'll be confided to everything built on top of the so-modified nixpkgs import)
