From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: replace the dbPassword option with dbPasswordFile
Date: Wed, 22 Mar 2017 22:38:10 +0000
Message-ID: <24146.c288561634@nixpkgs.nixlore.dev>
In-Reply-To: <24146@nixpkgs.nixlore.dev>
References: <24146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24146#issuecomment-288561634
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly to [other web-apps](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/pump.io.nix#L282) I added an example to the `dbPasswordFile` option: `"/run/keys/wordpress-dbpassword"`.

Is there anything that prevents this being mergeable?
