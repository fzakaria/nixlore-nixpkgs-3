From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd 238: bump revision for upstream bugfixes
Date: Sun, 08 Apr 2018 09:22:41 +0000
Message-ID: <38475.c379535079@nixpkgs.nixlore.dev>
In-Reply-To: <38475@nixpkgs.nixlore.dev>
References: <38475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38475#issuecomment-379535079
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems no kind of backporting is needed.  18.03 got reverted to systemd-237 before the release, and so far these bugs don't seem to affect earlier than 238, from what I've read.
