From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: use autoPatchelfHook, wrap properly
Date: Fri, 17 Jan 2020 18:37:55 +0000
Message-ID: <77850.c575744868@nixpkgs.nixlore.dev>
In-Reply-To: <77850@nixpkgs.nixlore.dev>
References: <77850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77850#issuecomment-575744868
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos  I believe `--prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ stdenv.cc.cc ] }"` is needed because some node module needs it.
