From: "yvt" <yvt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-ndi not working
Date: Thu, 02 Jul 2020 13:51:49 +0000
Message-ID: <82506.c653018414@nixpkgs.nixlore.dev>
In-Reply-To: <82506@nixpkgs.nixlore.dev>
References: <82506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82506#issuecomment-653018414
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct location seems to be `~/.config/obs-studio/plugins/obs-ndi/bin/64bit/obs-ndi.so` (replace `64bit` with `32bit` on a 32-bit system).
