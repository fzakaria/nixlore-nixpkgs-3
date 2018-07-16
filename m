From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg, ffmpeg-full: enable libvpx on Darwin
Date: Mon, 16 Jul 2018 10:21:13 +0000
Message-ID: <43601.c405204612@nixpkgs.nixlore.dev>
In-Reply-To: <43601@nixpkgs.nixlore.dev>
References: <43601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43601#issuecomment-405204612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43601&attempt_id=d31b29da-b41a-415f-ba3b-5c63042e7430)

Attempted: ffmpeg_4, ffmpeg-full

Partial log (click to expand)
```
  /nix/store/z6nfpf6q621kwg4wkdq1qikkcy9xz35f-ffmpeg-4.0.1
copying path '/nix/store/z6nfpf6q621kwg4wkdq1qikkcy9xz35f-ffmpeg-4.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1rbxmwpkhwp9s53gdk7hkg8bm23ishw4-libdc1394-2.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ygg1shv4nifz9v2lwq7yk9ngp7j3fpmf-ffmpeg-4.0.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/jx8x7hjjj0a4h3jq9yxa6yz7phx9r3sl-openal-soft-1.18.2' from 'https://cache.nixos.org'...
copying path '/nix/store/lhxdrskms1m9iibkssn7nw5gh24ibg7p-v4l-utils-1.14.2' from 'https://cache.nixos.org'...
copying path '/nix/store/akf3wzjiagvgrapg96dbjr5k228akv8g-vid-stab-0.98b' from 'https://cache.nixos.org'...
copying path '/nix/store/4dx6cm4i4pk7l314f2aami4q584r9acd-ffmpeg-full-4.0.1' from 'https://cache.nixos.org'...
/nix/store/ygg1shv4nifz9v2lwq7yk9ngp7j3fpmf-ffmpeg-4.0.1-bin
/nix/store/4dx6cm4i4pk7l314f2aami4q584r9acd-ffmpeg-full-4.0.1
```
