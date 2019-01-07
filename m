From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Enhance_Firefox=E2=80=99_Plasma_integration_with_file_open/?= =?utf-8?q?save_dialogs?=
Date: Mon, 07 Jan 2019 06:37:09 +0000
Message-ID: <53454.c451836028@nixpkgs.nixlore.dev>
In-Reply-To: <53454@nixpkgs.nixlore.dev>
References: <53454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53454#issuecomment-451836028
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll probably have to do something like this to expose the dbus service:
https://github.com/NixOS/nixpkgs/blob/7b207060f1673e1978ad26ffa94dafc18d4c8324/nixos/modules/services/desktops/flatpak.nix#L39
