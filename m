From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificate issues on unstable/19.09
Date: Tue, 12 Mar 2019 16:54:29 +0000
Message-ID: <57467.c472087052@nixpkgs.nixlore.dev>
In-Reply-To: <57467@nixpkgs.nixlore.dev>
References: <57467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57467#issuecomment-472087052
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I do not have it explicitly installed (it's not in `environment.systemPackages`, and not explicit via `nix-env -i`).

The certificates do exist in `/etc` and `/run/current-system/etc` though.
