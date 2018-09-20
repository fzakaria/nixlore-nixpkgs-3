From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd: Cannot upgrade Lenovo T460s firmware
Date: Thu, 20 Sep 2018 17:33:26 +0000
Message-ID: <45075.c423268974@nixpkgs.nixlore.dev>
In-Reply-To: <45075@nixpkgs.nixlore.dev>
References: <45075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45075#issuecomment-423268974
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to complete an update using `efivar` master (commit https://github.com/rhboot/efivar/commit/cff35642eac6699e30549db2db3341e7657bf4a6).

However, something in the process wiped all EFI boot entries, so I'll have to recover from install media. Not sure if this is a problem with `efivar`, `fwupd`, or the Lenovo updater.
