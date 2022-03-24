From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [replace] doesn't replace in rustBuildPackage
Date: Thu, 24 Mar 2022 16:15:32 +0000
Message-ID: <22177.c1077799682@nixpkgs.nixlore.dev>
In-Reply-To: <22177@nixpkgs.nixlore.dev>
References: <22177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22177#issuecomment-1077799682
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replace now crashes the build with a bad symlink
```txt
error: builder for '/nix/store/g5k2iq1gn2bw7c967dx2g6hjj2ahdil4-cargo-vendor-dir.drv' failed with exit code 1;
       last 1 log lines:
       > ln: failed to create symbolic link '/nix/store/dshpabbp5irzg2001fg5kj1spngb0260-cargo-vendor-dir/rnix-0.10.1/y4xbapipnj4vpp7b24srw43scnl5k62m-rnix-0.10.1': Permission denied
       For full logs, run 'nix log /nix/store/g5k2iq1gn2bw7c967dx2g6hjj2ahdil4-cargo-vendor-dir.drv'.
```

Full log is just the same line
