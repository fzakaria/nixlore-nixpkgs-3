From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_module/xss-lock:_add_package_to_systemPackages_?= =?utf-8?q?when_the_module_is_ena=E2=80=A6?=
Date: Tue, 21 Jul 2020 15:08:59 +0000
Message-ID: <85202.c661919219@nixpkgs.nixlore.dev>
In-Reply-To: <85202@nixpkgs.nixlore.dev>
References: <85202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85202#issuecomment-661919219
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that `xss-lock` is not added to the environment because there isn't any reason to run more than one instance of it. What is your use case for this change (and does it make sense to add it as a configuration instead)?
