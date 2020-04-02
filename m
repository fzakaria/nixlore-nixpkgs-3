From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: 440.59 -> 440.64
Date: Thu, 02 Apr 2020 18:18:26 +0000
Message-ID: <81454.c608023847@nixpkgs.nixlore.dev>
In-Reply-To: <81454@nixpkgs.nixlore.dev>
References: <81454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81454#issuecomment-608023847
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I had to apply [kernel-5.6.patch](https://github.com/Frogging-Family/nvidia-all/blob/master/patches/kernel-5.6.patch) and [linux-version.diff](https://github.com/Frogging-Family/nvidia-all/blob/master/patches/linux-version.diff) for this to compile for 5.6
