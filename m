From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added YNAB paid wine package.
Date: Tue, 28 Apr 2015 19:05:23 +0000
Message-ID: <7597.c97171879@nixpkgs.nixlore.dev>
In-Reply-To: <7597@nixpkgs.nixlore.dev>
References: <7597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7597#issuecomment-97171879
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I don't think we should do this. It's really going too far if we start including proprietary Windows packages in addition to Linux packages. 

Also, IMHO, the main consideration for accepting non-free packages is whether there is no (realistic) free alternative. For instance, you pretty much need the nvidia-x11 package if you want to do 3D graphics with NVIDIA hardware on Linux. But we already have free budgeting/accounting packages such as gnucash.
