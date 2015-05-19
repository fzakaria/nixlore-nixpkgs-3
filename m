From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] added flags/switches necessary to get openblas to compile on osx
Date: Tue, 19 May 2015 17:39:54 +0000
Message-ID: <7899.c103610539@nixpkgs.nixlore.dev>
In-Reply-To: <7899@nixpkgs.nixlore.dev>
References: <7899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7899#issuecomment-103610539
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adnelson Could you try fixing gfortran, if it really is that simple? I don't want to merge this yet because with the expanded platforms, Hydra will try to build it. But, we know it won't build on Darwin yet.
