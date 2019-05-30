From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA/Xorg segfaults with hardened profile
Date: Thu, 30 May 2019 19:23:06 +0000
Message-ID: <61489.c497453127@nixpkgs.nixlore.dev>
In-Reply-To: <61489@nixpkgs.nixlore.dev>
References: <61489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61489#issuecomment-497453127
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Service opessh worked with memoryAllocator provider jemalloc and scudo.
With memoryAllocator provider scudo not worked services - nginx unit and dovecot2
