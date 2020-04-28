From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird graphical glitches
Date: Tue, 28 Apr 2020 15:11:17 +0000
Message-ID: <86212.c620667938@nixpkgs.nixlore.dev>
In-Reply-To: <86212@nixpkgs.nixlore.dev>
References: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-620667938
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick look in [arch wiki](https://wiki.archlinux.org/index.php/AMDGPU#Installation) says that pre-GCN isn't supported by amdgpu, which seems to be your case (GCN introduced in 7xxx).
