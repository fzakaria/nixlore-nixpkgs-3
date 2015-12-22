From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: copy systemd-binfmt.service in
Date: Tue, 22 Dec 2015 08:14:13 +0000
Message-ID: <11860.c166550368@nixpkgs.nixlore.dev>
In-Reply-To: <11860@nixpkgs.nixlore.dev>
References: <11860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11860#issuecomment-166550368
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Yup! I made one that dispatches to WINE and Mono based on whether it's a CLR executable too: https://gist.github.com/nathan7/a8118bf5b047f5f77c6c
