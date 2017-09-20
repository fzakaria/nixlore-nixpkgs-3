From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fileystems: Fix boot fails with encrypted fs
Date: Wed, 20 Sep 2017 21:02:10 +0000
Message-ID: <29344.c330979941@nixpkgs.nixlore.dev>
In-Reply-To: <29344@nixpkgs.nixlore.dev>
References: <29344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29344#issuecomment-330979941
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the first glance, we could also check if any device has the `encrypted.keyFile` property set, right?
This would require not extra configuration from the user.
