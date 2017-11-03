From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam no longer works
Date: Fri, 03 Nov 2017 20:29:51 +0000
Message-ID: <30599.c341818361@nixpkgs.nixlore.dev>
In-Reply-To: <30599@nixpkgs.nixlore.dev>
References: <30599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30599#issuecomment-341818361
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get something similar. Just installed on an updated 17.03:

    Restarting Steam by request...
    Running Steam on nixos 17.03.1944.6233be812f 64-bit
    STEAM_RUNTIME has been set by the user to: /steamrt
    Pins potentially out-of-date, rebuilding...
    mkdir: cannot create directory ‘/nix/store/v64ajgyq5hs13qphk3zr4asagk1d099m-steam-fhs/steamrt/pinned_libs_32’: Read-only file system
    mkdir: cannot create directory ‘/nix/store/v64ajgyq5hs13qphk3zr4asagk1d099m-steam-fhs/steamrt/pinned_libs_64’: Read-only file system
    Error: You are missing the following 32-bit libraries, and Steam may not run:
    libGL.so.1
    Error:
    You are missing the following 32-bit libraries, and Steam may not run:
    libGL.so.1
    Press enter to continue:
