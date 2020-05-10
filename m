From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torchvision: 0.2.1 -> 0.6.0
Date: Sun, 10 May 2020 19:55:34 +0000
Message-ID: <82000.c626380734@nixpkgs.nixlore.dev>
In-Reply-To: <82000@nixpkgs.nixlore.dev>
References: <82000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82000#issuecomment-626380734
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `buildInputs` isn't used but `nativeBuildInputs` is used.

Anyway I think I remembered a reason why it should be downloaded from pypi, probably specifically for prebuilt cuda support.

This should build fine now, though I can't guarantee complete feature parity.
