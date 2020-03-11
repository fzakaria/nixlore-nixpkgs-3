From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabreeze: udev rules not installed
Date: Wed, 11 Mar 2020 17:18:23 +0000
Message-ID: <82303.r372966415@nixpkgs.nixlore.dev>
In-Reply-To: <82303@nixpkgs.nixlore.dev>
References: <82303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82303#pullrequestreview-372966415
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

no noticeable difference in closure size:
```
[10:16:26] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix path-info -Sh ./result
/nix/store/rzmy40ncvwa4yy4bhz507jn6phh9r0gv-python3.7-seabreeze-0.6.0	 258.1M
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-82303]$ nix path-info -Sh ./results/python37Packages.seabreeze
/nix/store/89wq8giy56pq8v1g0dp0ndmwjid9yz43-python3.7-seabreeze-0.6.0	 258.1M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
