From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 Zero Hydra Failures (generic + x86_64-linux)
Date: Wed, 07 Mar 2018 23:57:39 +0000
Message-ID: <36453.c371328645@nixpkgs.nixlore.dev>
In-Reply-To: <36453@nixpkgs.nixlore.dev>
References: <36453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36453#issuecomment-371328645
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dtzWill can't take a look right now, but I'd rather use patchshebangs in patch phase to fix /bin/sh deps

Yes.  I meant as way of explaining the failure, esp since it works on master/locally.  But we shouldn't rely on /bin/sh at all, that would be best!
