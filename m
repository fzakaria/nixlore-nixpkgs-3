From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: use Fedora's PulseAudio configuration
Date: Fri, 31 May 2019 23:04:12 +0000
Message-ID: <61746.c497885411@nixpkgs.nixlore.dev>
In-Reply-To: <61746@nixpkgs.nixlore.dev>
References: <61746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61746#issuecomment-497885411
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that fedora does some specific configuration for gdm and pulseaudio https://src.fedoraproject.org/rpms/gdm/blob/master/f/gdm.spec#_155 https://src.fedoraproject.org/rpms/gdm/blob/master/f/default.pa-for-gdm
