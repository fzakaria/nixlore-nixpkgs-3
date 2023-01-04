From: "p4block" <p4block@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.gnome-disk-utility unable to find sgdisk
Date: Wed, 04 Jan 2023 22:28:46 +0000
Message-ID: <62749.c1371502762@nixpkgs.nixlore.dev>
In-Reply-To: <62749@nixpkgs.nixlore.dev>
References: <62749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62749#issuecomment-1371502762
X-GitHub-Login: p4block
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that sgdisk --version crashes I would say the bug is in there and gnome-disks is innocently just trying to parse its (lack of) output
