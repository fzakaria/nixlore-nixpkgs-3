From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: buildFHSUserEnv doesn't work inside sandbox
Date: Wed, 01 Nov 2017 19:26:33 +0000
Message-ID: <31104.c341213016@nixpkgs.nixlore.dev>
In-Reply-To: <31104@nixpkgs.nixlore.dev>
References: <31104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31104#issuecomment-341213016
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think at this point you would need to use the `vmtools` to do this. See e.g. `buildRPM`.
