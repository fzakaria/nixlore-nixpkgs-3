From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: os-prober: test uses import-from-derivation
Date: Tue, 12 May 2020 18:00:38 +0000
Message-ID: <87679.c627501128@nixpkgs.nixlore.dev>
In-Reply-To: <87679@nixpkgs.nixlore.dev>
References: <87679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87679#issuecomment-627501128
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be OK by itself, but it's fed into `lib.escapeShellArg`.
