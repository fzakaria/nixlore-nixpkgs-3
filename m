From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make services.xserver.xkbDir conflict free when overriden.
Date: Sun, 29 Jan 2017 11:23:59 +0000
Message-ID: <21888.c275907799@nixpkgs.nixlore.dev>
In-Reply-To: <21888@nixpkgs.nixlore.dev>
References: <21888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21888#issuecomment-275907799
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce travis failures while on this branch.  Checking with nox and the maintainers script did not revealed anything locally.

I will cherry-pick this change on top of master. Feel free to revert in case of issues.
