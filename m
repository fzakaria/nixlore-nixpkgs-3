From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine can crash with nouveau graphics card
Date: Wed, 24 Feb 2021 22:41:32 +0000
Message-ID: <20580.c785432666@nixpkgs.nixlore.dev>
In-Reply-To: <20580@nixpkgs.nixlore.dev>
References: <20580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20580#issuecomment-785432666
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have time to take care of this right now, but it would be a good bug for a beginner. We can add the patch to [this list](https://github.com/NixOS/nixpkgs/blob/ca6fafaf236ce1a827c0c3e9ef3d4dfe8428616c/pkgs/development/libraries/qt-5/5.15/default.nix#L86) with `fetchpatch`. There are also patch lists for Qt 5.12 and Qt 5.14; I suppose it should be added there, too.
