From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libplacebo: 1.21.0 -> 1.29.0
Date: Tue, 24 Dec 2019 21:42:22 +0000
Message-ID: <76303.c568804730@nixpkgs.nixlore.dev>
In-Reply-To: <76303@nixpkgs.nixlore.dev>
References: <76303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76303#issuecomment-568804730
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added an extra commit (can also be squashed) for 1.29.1: https://code.videolan.org/videolan/libplacebo/-/tags/v1.29.1

Doesn't seem that important (I guess only "fix error message spam when rendering to minimized/hidden windows" should be relevant for Nixpkgs), but should be nice to have anyway :)

Tested it with `dav1dplay` (Vulkan).
