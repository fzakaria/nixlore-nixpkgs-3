From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /run/opengl-driver contains udev
Date: Wed, 17 Dec 2014 14:47:39 +0000
Message-ID: <5371.c67331844@nixpkgs.nixlore.dev>
In-Reply-To: <5371@nixpkgs.nixlore.dev>
References: <5371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5371#issuecomment-67331844
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update openvpn, you probably installed it with nix-env. Your system is using glibc 2.20 while openvpn still glibc 2.19.
