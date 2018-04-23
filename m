From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch: build broken with gnupg 2.2.6 (18.03)
Date: Mon, 23 Apr 2018 12:50:22 +0000
Message-ID: <39124.c383563523@nixpkgs.nixlore.dev>
In-Reply-To: <39124@nixpkgs.nixlore.dev>
References: <39124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39124#issuecomment-383563523
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

18.03 uses systemd 237 (master: 238). Anyway, making a change that rebuilds systemd to fix notmuch sounds a little scary on a stable release. Maybe there's another way to fix this...
