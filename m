From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olm: Allow building on Darwin
Date: Sun, 30 Jun 2019 21:32:21 +0000
Message-ID: <63958.c507069257@nixpkgs.nixlore.dev>
In-Reply-To: <63958@nixpkgs.nixlore.dev>
References: <63958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63958#issuecomment-507069257
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds for me on macos 10.13, but it "enables" the reverse dependency `weechat-matrix-bridge` - you should probably disable it for darwin until it gets fixed.
