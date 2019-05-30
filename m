From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA/Xorg segfaults with hardened profile
Date: Thu, 30 May 2019 14:05:54 +0000
Message-ID: <61489.c497341608@nixpkgs.nixlore.dev>
In-Reply-To: <61489@nixpkgs.nixlore.dev>
References: <61489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61489#issuecomment-497341608
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another possibility is to add service specific overrides to the malloc module to paper over known incompatibilities.
