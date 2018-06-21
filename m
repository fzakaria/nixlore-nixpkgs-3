From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Thu, 21 Jun 2018 08:13:35 +0000
Message-ID: <41723.c399015653@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-399015653
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade is a problem.  The closure size multiplied: `97 -> 338 MiB`.  It's such a difference that some nixos tests started to fail because of not fitting into the VM image anymore (or something like that), e.g. https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.installer.swraid.x86_64-linux
