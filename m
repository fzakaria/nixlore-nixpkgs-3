From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: 1.0.27 -> 1.0.28
Date: Sun, 26 Jan 2020 10:29:22 +0000
Message-ID: <78198.c578488608@nixpkgs.nixlore.dev>
In-Reply-To: <78198@nixpkgs.nixlore.dev>
References: <78198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78198#issuecomment-578488608
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, sorry for making the changes difficult to read. You could have asked me to make them differently.

This version bump needed more changes besides the new version number and checksum though:
- the upstream url has changed
- there are new dependencies
- some configure options have changed

Besides that I have also done the following with the intention to make it more readable and follow new trends I am seeing in too many nix expressions:
- listed one dependence per line
- put the dependence lists earlier
- quoted the home url

Thanks for merging.
