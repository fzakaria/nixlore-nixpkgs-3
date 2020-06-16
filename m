From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove myself from maintainers
Date: Tue, 16 Jun 2020 16:13:36 +0000
Message-ID: <22310.c644863702@nixpkgs.nixlore.dev>
In-Reply-To: <22310@nixpkgs.nixlore.dev>
References: <22310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22310#issuecomment-644863702
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou oh noes! Do you have `services.tlp.enable` set? You may also check this https://github.com/NixOS/nixos-hardware/pull/101/files#diff-a48130f1addab5c8712fc73f37aa7f2fR52-R79, as it has some hacks to reduce power drain.

There is also another hack for Intel CPUs, which reduces frequency hardway, which reduces battery usage - https://github.com/NixOS/nixos-hardware/pull/101/files#diff-b3acb2a24fc098d15130f0261a43ed78R38-R50
