From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipmitool: migrate to openssl 1.1
Date: Tue, 25 Feb 2020 23:16:54 +0000
Message-ID: <80987.c591128049@nixpkgs.nixlore.dev>
In-Reply-To: <80987@nixpkgs.nixlore.dev>
References: <80987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80987#issuecomment-591128049
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, while at it, can you replace the `configureFlagsArray` hackery in `preConfigure` with just setting `configureFlags`, and using `placeholder`?
