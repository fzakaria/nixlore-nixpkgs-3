From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail loudly when importing pkgs.lib inside the module system
Date: Sun, 06 Nov 2016 05:35:13 +0000
Message-ID: <19899.c258661853@nixpkgs.nixlore.dev>
In-Reply-To: <19899@nixpkgs.nixlore.dev>
References: <19899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19899#issuecomment-258661853
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, https://github.com/NixOS/nixpkgs/pull/19153 is remotely related to this.
It aims to separate NixOS and nixpkgs lib so the lib in the module system and the lib in nixpks are different.
