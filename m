From: "Apropheci" <Apropheci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chez and Haskell packages have no derivations
Date: Sun, 11 Aug 2019 01:12:12 +0000
Message-ID: <66383.c520191887@nixpkgs.nixlore.dev>
In-Reply-To: <66383@nixpkgs.nixlore.dev>
References: <66383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66383#issuecomment-520191887
X-GitHub-Login: Apropheci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it doesn't seem to have worked. Even trying to update my channels presented the same error.

```
aprophecy@TheBoi:~
$ nix-env  -iA nixos.chez
error: attribute 'nixos' in selection path 'nixos.chez' not found
aprophecy@TheBoi:~
$ nix-env  -iA chez-scheme
error: attribute 'chez-scheme' in selection path 'chez-scheme' not found
aprophecy@TheBoi:~
$ nix-env  -i chez-scheme
installing 'chez-scheme-9.5.2'
these paths will be fetched (2.38 MiB download, 4.69 MiB unpacked):
  /nix/store/lrabzp3xp0bj60gz3j4324b1z3qlyppf-chez-scheme-9.5.2
copying path '/nix/store/lrabzp3xp0bj60gz3j4324b1z3qlyppf-chez-scheme-9.5.2' from 'https://cache.nixos.org'...
error: cloning builder process: Operation not permitted
error: unable to start build process
aprophecy@TheBoi:~
$ nix-channel --update
unpacking channels...
error: cloning builder process: Operation not permitted
error: unable to start build process
error: program '/nix/store/hbhdjn5ik3byg642d1m11k3k3s0kn3py-nix-2.2.2/bin/nix-env' failed with exit code 1
```
