From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/supplicant: start LAN instances for wired interfaces
Date: Tue, 15 Sep 2026 11:04:46 +0000
Message-ID: <560660.c5679138233@nixpkgs.nixlore.dev>
In-Reply-To: <560660@nixpkgs.nixlore.dev>
References: <560660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660#issuecomment-5679138233
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915110446.7SPT9yCAgbVlbktw4sj0_uVAWQ3zELzFS0v0odmWhKc@z>

re 1., I both rebooted the machinen and removed and readded the interface viaethe remove and rescan file in the sysfs. So this is not the reason why it failed.

re 2., I set the driver mode to wired only. So also a dead end.
