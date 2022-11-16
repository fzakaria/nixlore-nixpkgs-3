From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Wed, 16 Nov 2022 21:29:02 +0000
Message-ID: <68489.c1317690718@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1317690718
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@l0b0 Ah, yes, the fixes were not backported, it should work on `unstable`, and in the upcoming `22.11` release.

There were a few PRs:

https://github.com/NixOS/nixpkgs/pull/186369
https://github.com/NixOS/nixpkgs/pull/186336
https://github.com/NixOS/nixpkgs/pull/175831
https://github.com/NixOS/nixpkgs/pull/176904
https://github.com/NixOS/nixpkgs/pull/175675
