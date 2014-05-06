From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: limit size of systemd journal to 256M by default
Date: Tue, 06 May 2014 10:32:07 +0000
Message-ID: <2539.c42286851@nixpkgs.nixlore.dev>
In-Reply-To: <2539@nixpkgs.nixlore.dev>
References: <2539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2539#issuecomment-42286851
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was doing `sudo journalctl -r` which uses less internally. I didn't know `journalctl -n`, and it's fast, only too short sometimes.
