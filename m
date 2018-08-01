From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Wed, 01 Aug 2018 01:56:20 +0000
Message-ID: <44183.c409423370@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-409423370
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it's working ok on master with mesa-18.0.3, and linux-4.17.11.

I had a look through the mesa bug database and didn't find anything obvious.  Maybe it's worth trying with xorg-server-1.20?
