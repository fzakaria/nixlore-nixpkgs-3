From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginx: Add option for enabling pagespeed, option for additional modules
Date: Tue, 20 Feb 2018 04:58:14 +0000
Message-ID: <33708.c366867156@nixpkgs.nixlore.dev>
In-Reply-To: <33708@nixpkgs.nixlore.dev>
References: <33708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33708#issuecomment-366867156
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs minor touch-up for `package` vs `cfg.package` after preStart improvement, otherwise config is evaluated with wrong nginx (that doesn't have extra modules such as pagespeed built in), I have a branch with this fix.
