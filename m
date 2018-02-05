From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Mon, 05 Feb 2018 18:10:34 +0000
Message-ID: <34387.c363170441@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-363170441
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed by #34628, which adds arith support ("math") among other things.  Presumably hydra builders will be using that soon-ish, not sure what plan is there.
