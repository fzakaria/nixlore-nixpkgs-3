From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Cups_(canon_pixma_mg6150)_=E2=80=9CColor_Manager:_no_profil?= =?utf-8?q?es_specified_in_PPD=E2=80=9D?=
Date: Tue, 18 Oct 2016 23:33:33 +0000
Message-ID: <19653.c254669453@nixpkgs.nixlore.dev>
In-Reply-To: <19653@nixpkgs.nixlore.dev>
References: <19653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19653#issuecomment-254669453
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you can narrow the problem down a bit by enabling debug in [cupsd.conf](https://linux.die.net/man/5/cupsd.conf) (`services.printing.extraConf`, `LogLevel`)
