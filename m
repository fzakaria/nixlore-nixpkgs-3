From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Security] 16.03 ntpd vulnerable
Date: Tue, 12 Jul 2016 21:59:40 +0000
Message-ID: <16892.c232194930@nixpkgs.nixlore.dev>
In-Reply-To: <16892@nixpkgs.nixlore.dev>
References: <16892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16892#issuecomment-232194930
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My personal preference is chrony, which should work fine with the nixos module: `services.chrony.enable = true;`
