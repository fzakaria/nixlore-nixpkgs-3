From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: Don't use github for patches
Date: Wed, 19 Mar 2014 07:04:14 +0000
Message-ID: <1983.c38022931@nixpkgs.nixlore.dev>
In-Reply-To: <1983@nixpkgs.nixlore.dev>
References: <1983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1983#issuecomment-38022931
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I did this mistake again. Some time ago I resolved to use github's *.diff instead of *.patch for this purpose, as the format seems deterministic.

In general, do you (anyone) think it's better to fetch patches or to include them in nixpkgs?
