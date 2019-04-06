From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.8.3 -> 0.8.12
Date: Sat, 06 Apr 2019 21:19:56 +0000
Message-ID: <58824.c480538566@nixpkgs.nixlore.dev>
In-Reply-To: <58824@nixpkgs.nixlore.dev>
References: <58824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58824#issuecomment-480538566
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a short update: I removed my commit again as I missed that `pytest-rerunfailures` is already fixed on master. I'm a bit hesitant now to merge this and probably leave the darwin build broken. I'll see if I can bootstrap a testing environment for this locally and report back.
