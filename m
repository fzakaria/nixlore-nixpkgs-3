From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: 2.078.0 -> 2.078.1
Date: Sat, 27 Jan 2018 20:59:16 +0000
Message-ID: <34324.c361014784@nixpkgs.nixlore.dev>
In-Reply-To: <34324@nixpkgs.nixlore.dev>
References: <34324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34324#issuecomment-361014784
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's intentional. New versions aren't merged into stable. At least that's my impression because none of my packages were ever backported AFAIK.
Such a policy would make sense too because major version changes can break things which is not something you want.
For me it's ok if the version is frozen in 17.09 till the next release.

Btw. normally people who merge a PR trigger a Bot Build to check if everything still works. See https://github.com/NixOS/nixpkgs/pull/34326 for example.
Are you missing permissions to do so?
