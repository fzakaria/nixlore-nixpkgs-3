From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: Add HiDPI support to gohufont
Date: Fri, 29 Mar 2019 15:29:49 +0000
Message-ID: <35003.c478041098@nixpkgs.nixlore.dev>
In-Reply-To: <35003@nixpkgs.nixlore.dev>
References: <35003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35003#issuecomment-478041098
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, it is not too complicated to install a single package from `master`, you would just replace `gohufont` with `((import /path/to/checked/out/nixpkgs {}).gohufont)`
