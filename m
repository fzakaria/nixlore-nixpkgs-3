From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Staging next
Date: Sun, 26 Aug 2018 15:12:38 +0000
Message-ID: <45643.c416045783@nixpkgs.nixlore.dev>
In-Reply-To: <45643@nixpkgs.nixlore.dev>
References: <45643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45643#issuecomment-416045783
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see nothing dangerous in there. Hydra [shows](https://hydra.nixos.org/eval/1475544?compare=1475427#tabs-now-fail) several regressions, but they're probably transient, e.g. libreoffice and erlang succeeded on the second try (but I didn't restart their reverse deps).   The other two platforms still have lots to build, though...
