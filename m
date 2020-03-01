From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipmitool: migrate to openssl 1.1
Date: Sun, 01 Mar 2020 06:31:02 +0000
Message-ID: <80987.c593062119@nixpkgs.nixlore.dev>
In-Reply-To: <80987@nixpkgs.nixlore.dev>
References: <80987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80987#issuecomment-593062119
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like you care about darwin here, so what about adding it into `meta.platforms`?

I can't verify this works on Darwin, as I don't have the hardware around - I just realized the mentioned substitution became a no-op.
