From: "xave" <xave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell's lib/links causes conflicts on Darwin
Date: Sun, 31 May 2020 18:44:06 +0000
Message-ID: <41069.c636511386@nixpkgs.nixlore.dev>
In-Reply-To: <41069@nixpkgs.nixlore.dev>
References: <41069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41069#issuecomment-636511386
X-GitHub-Login: xave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any resolution to this issue and  is it really as simple as pointing symlinks to the same place? I'm having to override libraries for every package because of conflicts between haskell library dylibs. 

For instance, I am trying to install regex-base and regex-posix. The dylib they are complaining about is the same file with the same hash: `DXu8ShLVgKTKig28mYwARV-ghc8.8.3.dylib`

Is this not supposed to be the type of scenario at which nix excels?
