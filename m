From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: apply .link even when networkd is disabled
Date: Sat, 14 Mar 2020 17:57:48 +0000
Message-ID: <82310.c599110530@nixpkgs.nixlore.dev>
In-Reply-To: <82310@nixpkgs.nixlore.dev>
References: <82310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82310#issuecomment-599110530
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I've been trying for at least an hour to reproduce the error locally and I failed.  That's why I simply reverted.  (Only after it occurred to me to bisect directly on Hydra.nixos.org.)
