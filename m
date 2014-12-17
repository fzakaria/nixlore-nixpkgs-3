From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /run/opengl-driver contains udev
Date: Wed, 17 Dec 2014 14:58:32 +0000
Message-ID: <5371.c67333564@nixpkgs.nixlore.dev>
In-Reply-To: <5371@nixpkgs.nixlore.dev>
References: <5371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5371#issuecomment-67333564
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eduarrrd `nix-store -qR $(readlink -f $(which openvpn))|grep glibc`
