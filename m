From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cysignals init
Date: Thu, 12 Apr 2018 09:59:54 +0000
Message-ID: <38781.c380747588@nixpkgs.nixlore.dev>
In-Reply-To: <38781@nixpkgs.nixlore.dev>
References: <38781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38781#issuecomment-380747588
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about in general, but in this specific case `propagatedBuildInputs` is correct. `cysignals` imports stuff from `cython`: https://github.com/sagemath/cysignals/blob/dfb52f066de9f703a8f236e845ded55cf7b2417c/src/scripts/cysignals-CSI-helper.py#L25
