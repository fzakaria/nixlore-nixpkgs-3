From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metrics.nix: add nix-env.qaCountDrv metric
Date: Fri, 22 Feb 2019 20:42:02 +0000
Message-ID: <56201.c466540245@nixpkgs.nixlore.dev>
In-Reply-To: <56201@nixpkgs.nixlore.dev>
References: <56201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56201#issuecomment-466540245
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By "difference" I meant adding `qaBroken := qaCount - qaCountDrv` instead of adding raw `qaCountDrv`.
