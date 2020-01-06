From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_bash_is_built_without_=E2=80=8BPGRP=5FPIPE?=
Date: Mon, 06 Jan 2020 16:50:52 +0000
Message-ID: <77055.c571216111@nixpkgs.nixlore.dev>
In-Reply-To: <77055@nixpkgs.nixlore.dev>
References: <77055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77055#issuecomment-571216111
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you're right - I was confusing before/after. Indeed the hydra version is correct, but when I rebuild on my machine I get `/* #undef PGRP_PIPE */`. Wonder what's causing that.
