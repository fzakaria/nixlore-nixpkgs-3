From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.ssh not working after 19.09 upgrade
Date: Sun, 27 Oct 2019 12:46:26 +0000
Message-ID: <72048.c546691317@nixpkgs.nixlore.dev>
In-Reply-To: <72048@nixpkgs.nixlore.dev>
References: <72048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72048#issuecomment-546691317
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my fault, I guess I changed something in my config because of the upgrade, and instead the contents of the keyFiles the path of the key files was set. So nothing is broken, everything is fine.
