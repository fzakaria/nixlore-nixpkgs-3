From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't load compiled code with GHC API using ghcWithPackages
Date: Sun, 01 Oct 2017 16:36:22 +0000
Message-ID: <29656.c333388911@nixpkgs.nixlore.dev>
In-Reply-To: <29656@nixpkgs.nixlore.dev>
References: <29656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29656#issuecomment-333388911
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by [`flip gopt_set Opt_BuildDynamicToo`](https://github.com/vaibhavsagar/experiments/commit/1adcc77e578358a99f32b3effef816d363005a20).
