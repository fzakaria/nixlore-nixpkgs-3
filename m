From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rngd: fix clean shutdown
Date: Tue, 25 Feb 2020 12:38:21 +0000
Message-ID: <80920.c590846197@nixpkgs.nixlore.dev>
In-Reply-To: <80920@nixpkgs.nixlore.dev>
References: <80920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80920#issuecomment-590846197
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same system and measurement on 19.09 shows 0.01 sys + 0.02 usr CPU time for `rngd`.
