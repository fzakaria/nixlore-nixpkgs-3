From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: tcp streaming & zeroconf
Date: Tue, 05 Jul 2016 19:47:12 +0000
Message-ID: <16713.c230582515@nixpkgs.nixlore.dev>
In-Reply-To: <16713@nixpkgs.nixlore.dev>
References: <16713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16713#issuecomment-230582515
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works better now. Knowing `systemctl --user restart pulseaudio` helps speed up testing (and `journalctl --user -u pulseaudio -f`).
