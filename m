From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todds: mark aarch64-linux as broken
Date: Mon, 14 Dec 2026 16:51:00 +0000
Message-ID: <601931.c7706767741@nixpkgs.nixlore.dev>
In-Reply-To: <601931@nixpkgs.nixlore.dev>
References: <601931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601931#issuecomment-7706767741
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are Gihub Action runners for arm64. You could try to use them for debugging.

Together with a service like upterm you can even login via ssh.

One action that should be somewhat usable out of the box is [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha).
