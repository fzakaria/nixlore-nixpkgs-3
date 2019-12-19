From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Thu, 19 Dec 2019 00:17:29 +0000
Message-ID: <39386.c567271427@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-567271427
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this can be closed now? All the linked PRs are merged, efivar was updated to 37 in #52322, and I’ve successfully installed multiple EFI updates on a ThinkPad Yoga X1 Gen 4 from NixOS 20.03 with no special configuration beyond `services.fwupd.enable = true`.
