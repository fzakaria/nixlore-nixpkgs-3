From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fflas-ffpack: disable all avx versions by default
Date: Wed, 25 Sep 2019 09:38:01 +0000
Message-ID: <69412.c534939918@nixpkgs.nixlore.dev>
In-Reply-To: <69412@nixpkgs.nixlore.dev>
References: <69412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69412#issuecomment-534939918
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c should we remove `fflas-ffpack_1` that you added in 9cb0a7b33d00ac26509a709d947a02efcb781919? There is no current use of it in nixpkgs, you probably added it in some old attempt to get sage running right?
