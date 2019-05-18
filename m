From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Ensure the colord user is a system user
Date: Sat, 18 May 2019 23:48:56 +0000
Message-ID: <61689.c493715242@nixpkgs.nixlore.dev>
In-Reply-To: <61689@nixpkgs.nixlore.dev>
References: <61689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61689#issuecomment-493715242
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the default value of `isSystemUser` should be changed to `true` to prevent this kind of thing from happening. If someone is configuring a normal user in their NixOS configuration, they'll almost certainly be using `isNormalUser = true`.
