From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Sun, 03 Nov 2019 13:35:25 +0000
Message-ID: <70352.c549137214@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-549137214
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a systemd-nspawn test which downloads an nspawn container via http from a local server, and ensures sha256sum verification and gpg signature verification work. PTAL.
