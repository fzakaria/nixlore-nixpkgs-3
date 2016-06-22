From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Wed, 22 Jun 2016 17:54:16 +0000
Message-ID: <16391.c227824683@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-227824683
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The big tarballs have the same release timing and mirroring as the small ones. We do fix output of the unpacked packages (all the thousands of them). AFAIK the svn is only for the infrastructure like the common binaries and not for the hundreds of megabytes (compressed) of packages.
