From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hwdb.bin does not exist, please run udevadm hwdb --update
Date: Tue, 09 Dec 2014 14:30:35 +0000
Message-ID: <5260.c66290294@nixpkgs.nixlore.dev>
In-Reply-To: <5260@nixpkgs.nixlore.dev>
References: <5260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5260#issuecomment-66290294
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- hwdb: I read on some Arch forum that the hwdb message should be ignored and will disappear in some following systemd release.
- systemd-logind: #4923

I believe the real problem is that our `ati_unfree` doesn't work ATM (#5266). If you find the problem looks different, probably open a fresh issue.
