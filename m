From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.4-P1 -> 9.14.2
Date: Sun, 09 Jun 2019 07:56:06 +0000
Message-ID: <61619.c500193303@nixpkgs.nixlore.dev>
In-Reply-To: <61619@nixpkgs.nixlore.dev>
References: <61619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61619#issuecomment-500193303
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is in nixos-unstable now.  The darwin problem from this PR was trivial to fix in #62882, but [the test](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.bind.x86_64-linux) is broken, most likely due to this PR as well.  Any idea what's wrong?
