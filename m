From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.resolutions does not apply in qemu VMs
Date: Fri, 19 Jun 2020 07:54:43 +0000
Message-ID: <18523.c646496005@nixpkgs.nixlore.dev>
In-Reply-To: <18523@nixpkgs.nixlore.dev>
References: <18523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18523#issuecomment-646496005
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As reported by @ThibautMarty , `lib.mkOverride` is needed to change the resolution.
