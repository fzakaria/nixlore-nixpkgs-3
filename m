From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.mysqlReplication is broken
Date: Fri, 17 May 2019 11:15:05 +0000
Message-ID: <61523.c493417613@nixpkgs.nixlore.dev>
In-Reply-To: <61523@nixpkgs.nixlore.dev>
References: <61523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61523#issuecomment-493417613
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure seems to have been introduced with #51314 and the first failing hydra job is: https://hydra.nixos.org/build/85547230
