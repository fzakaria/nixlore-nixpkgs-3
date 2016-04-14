From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated for 2+ weeks
Date: Thu, 14 Apr 2016 16:15:20 +0000
Message-ID: <14595.c210029014@nixpkgs.nixlore.dev>
In-Reply-To: <14595@nixpkgs.nixlore.dev>
References: <14595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14595#issuecomment-210029014
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't think that's the problem but our multilib GCC, like I said in https://github.com/NixOS/nixpkgs/issues/14595#issuecomment-209866424.

In fact, if you try to build `rr` (another `stdenv_32bit` user) the exact same problem is there as well.
