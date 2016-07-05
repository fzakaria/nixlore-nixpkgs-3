From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: single binary build
Date: Tue, 05 Jul 2016 13:55:55 +0000
Message-ID: <16406.c230485107@nixpkgs.nixlore.dev>
In-Reply-To: <16406@nixpkgs.nixlore.dev>
References: <16406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16406#issuecomment-230485107
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, `/usr/bin/env` should become a symlink to a wrapper around the coreutils executable, so that one should be fine.
