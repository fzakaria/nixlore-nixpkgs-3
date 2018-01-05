From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack_capture: 0.9.69 -> 0.9.73
Date: Fri, 05 Jan 2018 23:11:08 +0000
Message-ID: <33489.r87048127@nixpkgs.nixlore.dev>
In-Reply-To: <33489@nixpkgs.nixlore.dev>
References: <33489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33489#pullrequestreview-87048127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: aarch64-linux

```
gcc -I/opt/local/include -O3 -DVERSION=\"0.9.73\" -Wall -Wextra -Wno-unused jack_capture.c vringbuffer.c upwaker.c osc.c -o jack_capture  -ljack -lsndfile -lm -lpthread -lrt `cat config_flags`
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s8j30imvwspb5c5kl1j5f1sfxvz7f19j-jack_capture-0.9.73
shrinking /nix/store/s8j30imvwspb5c5kl1j5f1sfxvz7f19j-jack_capture-0.9.73/bin/jack_capture
strip is /nix/store/c6qj0j45xizkrx58i65j75a5ysmqhgrs-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s8j30imvwspb5c5kl1j5f1sfxvz7f19j-jack_capture-0.9.73/bin
patching script interpreter paths in /nix/store/s8j30imvwspb5c5kl1j5f1sfxvz7f19j-jack_capture-0.9.73
checking for references to /build in /nix/store/s8j30imvwspb5c5kl1j5f1sfxvz7f19j-jack_capture-0.9.73...
/nix/store/s8j30imvwspb5c5kl1j5f1sfxvz7f19j-jack_capture-0.9.73
```
