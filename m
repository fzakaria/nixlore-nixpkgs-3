From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.19
Date: Mon, 10 Mar 2014 19:40:36 +0000
Message-ID: <1840.c37225030@nixpkgs.nixlore.dev>
In-Reply-To: <1840@nixpkgs.nixlore.dev>
References: <1840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1840#issuecomment-37225030
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ehm, so what about **creating a jobset** on Hydra for the set of changes in https://github.com/vcunat/nixpkgs/compare/NixOS:master...p%2Fstdenv ? I don't expect any serious issues, but it seems at least good to have binaries **before** merging to master (it will take Hydra a few days, I guess).
