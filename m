From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt5: 5.12.4 -> 5.12.5
Date: Tue, 08 Oct 2019 01:04:38 +0000
Message-ID: <70689.c539268433@nixpkgs.nixlore.dev>
In-Reply-To: <70689@nixpkgs.nixlore.dev>
References: <70689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70689#issuecomment-539268433
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:tada: 

> Changes to Darwin patch occurred after I originally put this together,
> so optimistically reset to what the latest change was -- which may not
> apply or make sense for 5.12.5, but we'll see.

It wasn't working yet, anyway. I don't have a macOS builder, so I have to spam Hydra via `staging`. :slightly_frowning_face: We really need to get Darwin onto a supported Qt branch (5.12 is LTS, 5.11 is EOL).
