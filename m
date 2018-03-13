From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gfortran fails to build
Date: Tue, 13 Mar 2018 18:19:01 +0000
Message-ID: <36754.c372767537@nixpkgs.nixlore.dev>
In-Reply-To: <36754@nixpkgs.nixlore.dev>
References: <36754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36754#issuecomment-372767537
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #36919 , although again fixing dependence on `/bin/sh` is best.  But there's no reason for us to ship a known-broken /bin/sh in the meantime.
