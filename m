From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sshd: Current command vanished from the unit file, execution of the command list won't be resumed.
Date: Mon, 15 Jun 2020 11:09:14 +0000
Message-ID: <87669.c644063231@nixpkgs.nixlore.dev>
In-Reply-To: <87669@nixpkgs.nixlore.dev>
References: <87669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87669#issuecomment-644063231
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the comment made:
https://github.com/NixOS/nixpkgs/blob/9110f85c91dc6ca300d54010213be3308fa9aa73/nixos/modules/services/networking/dhcpcd.nix#L195

I wish we could avoid the warning but I guess it is inevitable when using `stopIfChanged = false;`, isn't it?
