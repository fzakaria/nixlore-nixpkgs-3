From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server: build against jre_headless
Date: Thu, 02 Apr 2020 17:02:25 +0000
Message-ID: <84075.r386622110@nixpkgs.nixlore.dev>
In-Reply-To: <84075@nixpkgs.nixlore.dev>
References: <84075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84075#pullrequestreview-386622110
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

the closure savings is nice:
```
/nix/store/yya43qh27hqdnciay5zp7kxdhr29zisw-minecraft-server-1.15.2	 424.9M
/nix/store/w4ssi04ankgz3ls49qcpg2qzp97xr8gz-minecraft-server-1.15.2	 168.9M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
