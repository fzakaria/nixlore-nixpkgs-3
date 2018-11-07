From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: add libglvnd dep
Date: Wed, 07 Nov 2018 15:56:42 +0000
Message-ID: <49873.c436673096@nixpkgs.nixlore.dev>
In-Reply-To: <49873@nixpkgs.nixlore.dev>
References: <49873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49873#issuecomment-436673096
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! Since you had the problem on 18.09, you may also want to create a PR to backport this to the last stable release. For that you'd need to `cherry-pick -x` this commit on top of the `release-18.09` branch.
