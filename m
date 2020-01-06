From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/systemd:_Explicitly_put_default_path_pack?= =?utf-8?q?ages_after_othe=E2=80=A6?=
Date: Mon, 06 Jan 2020 18:04:02 +0000
Message-ID: <77088.c571243966@nixpkgs.nixlore.dev>
In-Reply-To: <77088@nixpkgs.nixlore.dev>
References: <77088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77088#issuecomment-571243966
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intersting: this already happened once: https://github.com/NixOS/nixpkgs/issues/55886#issuecomment-465094341. I fixed it by lowering the priority of systemd (d16a24379a6132be26f4443ba911d5e5d9dfc002). I'm not sure why it happened last year. Also, do you know why/how did your PR affect priorities?
