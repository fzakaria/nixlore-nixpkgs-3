From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MinGW-W64 cross-compilation bug roundup
Date: Fri, 10 Jan 2020 23:29:39 +0000
Message-ID: <24984.c573245624@nixpkgs.nixlore.dev>
In-Reply-To: <24984@nixpkgs.nixlore.dev>
References: <24984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24984#issuecomment-573245624
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL2 builds broken .la files, saying the application should look for a `.a` in `/nix/store/xxx/lib` instead of a `.dll` in `/nix/store/xxx/bin`.
