From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/doc/manual:_handle_unescaped_`<=E2=80=A6>`_in_nixos_m?= =?utf-8?q?odule_descriptions?=
Date: Sun, 17 Mar 2024 12:30:53 +0000
Message-ID: <61800.c2002442178@nixpkgs.nixlore.dev>
In-Reply-To: <61800@nixpkgs.nixlore.dev>
References: <61800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61800#issuecomment-2002442178
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're not using docbook anymore, but mdbook. So while this is related to "some characters in the description might cause the build to fail", it's another issue. Can you open a new issue with it in nixpkgs, containing the logs?
