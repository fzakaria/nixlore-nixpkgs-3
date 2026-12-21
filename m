From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-12-12
Date: Mon, 21 Dec 2026 04:57:29 +0000
Message-ID: <601400.c7902058796@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400#issuecomment-7902058796
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221045729.FkWZ9rjRH-kggv1QtvZxu8Ui3g8NvFiRRxRRC5mZpGA@z>

Another channel blocker:
- [ ] `amazonImage` fails with a kernel crash
  https://hydra.nixos.org/build/357915542/step/27/log/tail (I reproduce it locally)
  Maintainers @nixos/amis probably
  https://github.com/NixOS/nixpkgs/pull/606298
