From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS Sierra and Haskell "malformed mach-o: load commands size"
Date: Sat, 04 Mar 2017 09:41:32 +0000
Message-ID: <22810.c284140513@nixpkgs.nixlore.dev>
In-Reply-To: <22810@nixpkgs.nixlore.dev>
References: <22810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22810#issuecomment-284140513
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like http://nixos.org/nixpkgs/manual/#how-to-build-with-profiling-enabled, but instead of `enableLibraryProfiling = true` set

    enableSharedExecutables = false;
    enableSharedLibraries = false;
