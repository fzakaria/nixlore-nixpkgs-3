From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] giac, xcas: init at 1.4.9
Date: Sat, 30 Sep 2017 21:41:02 +0000
Message-ID: <29947.c333337791@nixpkgs.nixlore.dev>
In-Reply-To: <29947@nixpkgs.nixlore.dev>
References: <29947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29947#issuecomment-333337791
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien Please review my changes in 0e725f43066921b2e4d5366c12c14576289086e8
I've noticed that `hevea` is not used during the build (the package must be installing pregenerated documentation), I'll delete it before the merge if it will remain unused.
