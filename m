From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kernel: remove 3.11 series (EOL'd), add new lockdep tool from Linux 3.14
Date: Tue, 01 Apr 2014 07:11:35 +0000
Message-ID: <2090.c39176782@nixpkgs.nixlore.dev>
In-Reply-To: <2090@nixpkgs.nixlore.dev>
References: <2090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2090#issuecomment-39176782
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for removing EOL'd kernels. We should also consider switching the default kernel from 3.10 to 3.12; 3.10 has planned support for another year and a half, but I think there was consensus that the latest longterm should be the default. _(Currently it's mainly about choosing what people get in release-14.04.)_
