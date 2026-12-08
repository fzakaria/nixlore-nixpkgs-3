From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 08 Dec 2026 00:29:40 +0000
Message-ID: <596488.c7500740804@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7500740804
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208002940.b_8cwdHG5xcScTbGaYIbCOvxnjleGZMfYZ64MhVER4w@z>

I've been out of the loop on Wine/DXMT stuff for the past few months, but would be happy to help test stuff.
I like @fractuscontext's idea to compile Metal shaders [at runtime](https://github.com/fractuscontext/wine-darwin-nix/tree/main/xcrun-metal), which saves a lot of headache with building DXMT.
