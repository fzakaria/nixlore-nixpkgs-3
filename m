From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: `nixpkgs.config.firefox.enableVLC = true` is broken on 18.03
Date: Thu, 23 Aug 2018 07:58:17 +0000
Message-ID: <44930.c415327021@nixpkgs.nixlore.dev>
In-Reply-To: <44930@nixpkgs.nixlore.dev>
References: <44930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44930#issuecomment-415327021
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is _now_ caused by another source on `master`; it should be fixed by https://github.com/NixOS/nixpkgs/pull/45442 (in `staging` branch, half of binaries built ATM).
