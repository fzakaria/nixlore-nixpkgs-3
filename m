From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] glibc: 2.30 -> 2.31
Date: Wed, 19 Feb 2020 10:41:20 +0000
Message-ID: <79391.c588155263@nixpkgs.nixlore.dev>
In-Reply-To: <79391@nixpkgs.nixlore.dev>
References: <79391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79391#issuecomment-588155263
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In config it has very few scheduling shares, so Hydra should automatically give priority to other jobs.
