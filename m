From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Handle submodules for type "either"
Date: Sun, 20 Mar 2016 13:57:02 +0000
Message-ID: <14053.c198932772@nixpkgs.nixlore.dev>
In-Reply-To: <14053@nixpkgs.nixlore.dev>
References: <14053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14053#issuecomment-198932772
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig 

> Hm, I think this makes more sense and we should also ensure that either will bail out with an error if someone tries to use it in conjunction with a submodule

I agree, if we have the possibility of failing sooner we should consider it.
