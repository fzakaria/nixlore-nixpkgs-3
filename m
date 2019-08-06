From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_idea-ultimate:_cannot_create_directory_=E2=80=98/nix/store/?= =?utf-8?q?a7x16dw57q0q99yddady95a7z76qbkjb-idea-ultimate-2018.3.4/idea-ul?= =?utf-8?q?timate-2018.3.4/plugins/terminal/.cache=E2=80=99:_Read-only_fil?= =?utf-8?q?e_system?=
Date: Tue, 06 Aug 2019 06:01:15 +0000
Message-ID: <58998.c518516225@nixpkgs.nixlore.dev>
In-Reply-To: <58998@nixpkgs.nixlore.dev>
References: <58998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58998#issuecomment-518516225
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does persist. It is probably relevant that my shell is zsh. If I switch to bash, the error does not appear any more.

I have Tools / Terminal / Shell path set to /run/current-system/sw/bin/zsh in Intellij settings. I use the grml zsh config.

The error disappears if I uncheck Tools / Terminal / Shell integration in Intellij settings.
