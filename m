From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libplacebo: 1.21.0 -> 1.29.0
Date: Tue, 24 Dec 2019 02:28:11 +0000
Message-ID: <76303.r336062453@nixpkgs.nixlore.dev>
In-Reply-To: <76303@nixpkgs.nixlore.dev>
References: <76303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76303#pullrequestreview-336062453
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Changes look okay: https://code.videolan.org/videolan/libplacebo/-/tags/v1.29.0
- Reverse dependencies build: `nix-build -A dav1d -A mpv`

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
