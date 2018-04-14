From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with "No such file or directory"
Date: Sat, 14 Apr 2018 12:53:08 +0000
Message-ID: <38928.c381327139@nixpkgs.nixlore.dev>
In-Reply-To: <38928@nixpkgs.nixlore.dev>
References: <38928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38928#issuecomment-381327139
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a quick look into bootctl sources (systemd), I'm taking a guess that your machine is booted in MBR/BIOS mode, not EFI.
