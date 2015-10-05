From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-cargo-deps: sh -> bash
Date: Mon, 05 Oct 2015 07:12:40 +0000
Message-ID: <10123.c145446949@nixpkgs.nixlore.dev>
In-Reply-To: <10123@nixpkgs.nixlore.dev>
References: <10123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10123#issuecomment-145446949
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maurer Do you know why it would result in different values for `depsSha256`?

Since `/bin/sh` is already bash in NixOS, it should behave the same... I don't see how changing the shebang line at the top of the script to point directly at the bash binary would affect the output of the script...
