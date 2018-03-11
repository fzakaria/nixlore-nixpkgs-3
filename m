From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen: dom0 boots with Linux 4.9 but not with 4.14
Date: Sun, 11 Mar 2018 21:50:46 +0000
Message-ID: <36398.c372152652@nixpkgs.nixlore.dev>
In-Reply-To: <36398@nixpkgs.nixlore.dev>
References: <36398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36398#issuecomment-372152652
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue is no longer reproducible on current master or 18.03 (with Linux 4.14.26). 
Looks fine with Xen 4.8 and 4.10.
I suspect this was caused by an earlier version of Linux 4.14. Closing.
