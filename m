From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vagrant: 2.1.2 -> 2.2.0 + vagrant-libvirt: init at 2.2.0
Date: Wed, 07 Nov 2018 08:03:09 +0000
Message-ID: <49220.c436537386@nixpkgs.nixlore.dev>
In-Reply-To: <49220@nixpkgs.nixlore.dev>
References: <49220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49220#issuecomment-436537386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49220&attempt_id=75403473-bf9f-43a1-9070-4cbc391488f2)

Attempted: libvirt

The following builds were skipped because they don't evaluate on x86_64-darwin: vagrant-libvirt

Partial log (click to expand)
```
error: attribute 'vagrant-libvirt' in selection path 'vagrant-libvirt' not found

these paths will be fetched (6.28 MiB download, 34.90 MiB unpacked):
  /nix/store/bcc2z2yf4yyz9gc05y8a92h08jhgvkdp-libvirt-4.7.0
  /nix/store/flapr8kw19b83ld18qxnlznrs0fxsv3i-dnsmasq-2.79
  /nix/store/lzg7cy1is3x1aj175w56n6x0ckjsbxbb-yajl-2.1.0
copying path '/nix/store/lzg7cy1is3x1aj175w56n6x0ckjsbxbb-yajl-2.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/flapr8kw19b83ld18qxnlznrs0fxsv3i-dnsmasq-2.79' from 'https://cache.nixos.org'...
copying path '/nix/store/bcc2z2yf4yyz9gc05y8a92h08jhgvkdp-libvirt-4.7.0' from 'https://cache.nixos.org'...
/nix/store/bcc2z2yf4yyz9gc05y8a92h08jhgvkdp-libvirt-4.7.0
```
