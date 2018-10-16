From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb-compat: 0.1.5 -> 0.1.7 && change libusb source to GitHub
Date: Tue, 16 Oct 2018 09:29:05 +0000
Message-ID: <48434.c430168009@nixpkgs.nixlore.dev>
In-Reply-To: <48434@nixpkgs.nixlore.dev>
References: <48434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48434#issuecomment-430168009
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do a rebase of the commit range that you added on top of master to the staging branch: [#48471 (comment)](https://github.com/NixOS/nixpkgs/pull/48471#issuecomment-430034099)

Thanks for the hint! I tried your approach, it somehow didn't work. Ended up creating a new branch from staging and cherry picking my commits onto it. Worked like a charm.
