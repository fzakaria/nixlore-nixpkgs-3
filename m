From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with unified cgroup hierarchy are broken on 18.09
Date: Sun, 23 Jun 2019 19:40:17 +0000
Message-ID: <48749.c504780783@nixpkgs.nixlore.dev>
In-Reply-To: <48749@nixpkgs.nixlore.dev>
References: <48749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48749#issuecomment-504780783
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uvNikita did you try if this is fixed with latest nixos upstream (systemd 242 - https://github.com/NixOS/nixpkgs/pull/61321)?

If that's the case, we should backport #48771 and https://github.com/systemd/systemd/pull/10813 to 19.03.
