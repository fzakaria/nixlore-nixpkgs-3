From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwarf-fortress: 0.44.10 -> 0.44.11
Date: Sat, 30 Jun 2018 09:13:06 +0000
Message-ID: <42554.c401528739@nixpkgs.nixlore.dev>
In-Reply-To: <42554@nixpkgs.nixlore.dev>
References: <42554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42554#issuecomment-401528739
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... 

```Initialized empty Git repository in /nix/store/98q0dd767bi3jbpwc6br9l039g5hli2b-source/.git/
remote: Counting objects: 860, done.
remote: Compressing objects: 100% (787/787), done.
remote: Total 860 (delta 65), reused 359 (delta 39), pack-reused 0
Receiving objects: 100% (860/860), 2.45 MiB | 13.47 MiB/s, done.
Resolving deltas: 100% (65/65), done.
unpacking sources
unpacking source archive /nix/store/gbihjsjgjb3nx6gj0a5rx3rdy5smcrl4-source
From https://github.com/DFHack/dfhack
 * tag               0.44.11-alpha1 -> FETCH_HEAD
source root is source
patching sources
configuring
fixing cmake files...
Switched to a new branch 'fetchgit'
cmake flags: -GNinja -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/k8k0bnf75pgwrzpap76bss3cybz95p5v-dwarf-therapist-original-40.1.0/include -DCMAKE_INSTALL_LIBDIR=/nix/store/k8k0bnf75pgwrzpap76bss3cybz95p5v-dwarf-therapist-original-40.1.0/lib -DCMAKE_INSTALL_NAME_DIR=/nix/store/k8k0bnf75pgwrzpap76bss3cybz95p5v-dwarf-therapist-original-40.1.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip -DCMAKE_RANLIB=/nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/ranlib -DCMAKE_AR=/nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/k8k0bnf75pgwrzpap76bss3cybz95p5v-dwarf-therapist-original-40.1.0
Submodule 'depends/clsocket' (https://github.com/DFHack/clsocket.git) registered for path 'depends/clsocket'
Submodule 'library/xml' (https://github.com/DFHack/df-structures.git) registered for path 'library/xml'
Submodule 'plugins/isoworld' (https://github.com/DFHack/isoworld.git) registered for path 'plugins/isoworld'
Submodule 'plugins/stonesense' (https://github.com/DFHack/stonesense.git) registered for path 'plugins/stonesense'
Submodule 'scripts2' (https://github.com/DFHack/scripts.git) registered for path 'scripts'
error: key does not contain a section: .url
```

#39956 maybe? None of the submodules have spaces though...
