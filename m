From: "hypersw" <hypersw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS in Windows Store for Windows Subsystem for Linux (WSL)
Date: Tue, 15 Dec 2020 18:21:40 +0000
Message-ID: <30391.c745475041@nixpkgs.nixlore.dev>
In-Reply-To: <30391@nixpkgs.nixlore.dev>
References: <30391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30391#issuecomment-745475041
X-GitHub-Login: hypersw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any *specific* instructions for planting it into the WSL? Preferably, ones which do not involve writing an app in C++ and compiling it with Visual Studio. Everything there sounds not too hard — if you've done it before, and got all the tooling. But for the first time…

If not in the Store, a ready set of the DistroLauncher and `install.tar.gz` would be nice to have.

Rumors are, you can install an `install.tar.gz` by placing it alongside an `Ubuntu.exe` and running, but the part which says "It is expected that /nix/var/nix/profiles/system/activate is run during installation, for example as part of the DistributionInfo::CreateUser function" sounds as if it could be a problem.

Another issue is that you need NixOS to make a tar.gz you need to run NixOS, which in context of our task (running NixOS on Windows NT) sounds close to "unzip.zip".
