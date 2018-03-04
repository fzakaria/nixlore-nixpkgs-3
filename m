From: "mfiano" <mfiano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-gpt-auto-generator fails when switching configurations
Date: Sun, 04 Mar 2018 04:51:17 +0000
Message-ID: <35681.c370202008@nixpkgs.nixlore.dev>
In-Reply-To: <35681@nixpkgs.nixlore.dev>
References: <35681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35681#issuecomment-370202008
X-GitHub-Login: mfiano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arximboldi That someone he was referring to was me :) To get rid of the error on the terminal when doing a switch, you can set the boot parameter `systemd.gpt_auto=0` as well
