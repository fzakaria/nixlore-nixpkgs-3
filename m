From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: don't use default /lib64/ when searching for libs
Date: Sat, 09 May 2015 15:13:31 +0000
Message-ID: <7698.c100504284@nixpkgs.nixlore.dev>
In-Reply-To: <7698@nixpkgs.nixlore.dev>
References: <7698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7698#issuecomment-100504284
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this PR, the idea is to help it find nix packaged stuff,

The issue linked had the idea to stop searching impure paths, but I don't know if that's going to be possible for certain situations, as you can specify where cmake will look when writing the CMakeLists.txt file, or at least that's my understanding.
