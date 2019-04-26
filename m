From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.03] python3.pkgs.joblib fails to build due to test failure
Date: Fri, 26 Apr 2019 06:58:37 +0000
Message-ID: <60248.c486948806@nixpkgs.nixlore.dev>
In-Reply-To: <60248@nixpkgs.nixlore.dev>
References: <60248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60248#issuecomment-486948806
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> builder for '/nix/store/sk913x41632c4413r87qpcddz9fgw43i-python3.6-joblib-0.13.2.drv' failed with exit code 1

That's definitely not `python3.pkgs.joblib`. `python36.pkgs.joblib` also builds fine. Please provide info on how to reproduce this.
