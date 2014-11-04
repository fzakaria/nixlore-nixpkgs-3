From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tmp
Date: Tue, 04 Nov 2014 03:32:37 +0000
Message-ID: <3375.c61588796@nixpkgs.nixlore.dev>
In-Reply-To: <3375@nixpkgs.nixlore.dev>
References: <3375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3375#issuecomment-61588796
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, `systemd-tmpfiles-setup.service` is deleting files too late in the boot process.
See #4825.
