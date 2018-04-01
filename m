From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 Zero Hydra Failures - aarch64 edition
Date: Sun, 01 Apr 2018 06:55:09 +0000
Message-ID: <32326.c377767093@nixpkgs.nixlore.dev>
In-Reply-To: <32326@nixpkgs.nixlore.dev>
References: <32326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32326#issuecomment-377767093
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kbfs is broken because it uses a vendored keybase client which doesn't support arm (the non vendored one does). I'll send them a PR to get it fixed.

EDIT - nvm this is working currently.
