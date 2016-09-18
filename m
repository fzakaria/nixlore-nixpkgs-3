From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: update default to use grub for UEFI as well
Date: Sun, 18 Sep 2016 15:31:20 +0000
Message-ID: <18731.c247854377@nixpkgs.nixlore.dev>
In-Reply-To: <18731@nixpkgs.nixlore.dev>
References: <18731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18731#issuecomment-247854377
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO grub is overkill given the existence of the EFI boot stub in the kernel and the services EFI provides, plus the integration of systemd-boot with systemd is nice. But I don't feel too strongly about this as long as it works, so I'll leave this to other reviewers.
