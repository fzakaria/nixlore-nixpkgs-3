From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: 5.125 -> 5.127
Date: Fri, 17 Aug 2018 13:53:43 +0000
Message-ID: <45261.c413873238@nixpkgs.nixlore.dev>
In-Reply-To: <45261@nixpkgs.nixlore.dev>
References: <45261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45261#issuecomment-413873238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45261&attempt_id=17b4db5c-39b6-46ff-a420-1ed7946f6be2)

Attempted: byobu

Partial log (click to expand)
```
/nix/store/bbac8cvg7dsgwhf2abfzyaqz9s69sa8r-byobu-5.127/lib/byobu/include/common: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/bbac8cvg7dsgwhf2abfzyaqz9s69sa8r-byobu-5.127/lib/byobu/include/constants: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/bbac8cvg7dsgwhf2abfzyaqz9s69sa8r-byobu-5.127/lib/byobu/include/notify_osd: interpreter directive changed from "/usr/bin/perl" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl"
/nix/store/bbac8cvg7dsgwhf2abfzyaqz9s69sa8r-byobu-5.127/lib/byobu/include/shutil: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/bbac8cvg7dsgwhf2abfzyaqz9s69sa8r-byobu-5.127/lib/byobu/include/colors: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/bbac8cvg7dsgwhf2abfzyaqz9s69sa8r-byobu-5.127/lib/byobu/include/dirs: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/bbac8cvg7dsgwhf2abfzyaqz9s69sa8r-byobu-5.127/lib/byobu/include/tmux-send-command-to-all-windows: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/bbac8cvg7dsgwhf2abfzyaqz9s69sa8r-byobu-5.127/lib/byobu/include/mondrian: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/bbac8cvg7dsgwhf2abfzyaqz9s69sa8r-byobu-5.127/lib/byobu/include/cycle-status: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bbac8cvg7dsgwhf2abfzyaqz9s69sa8r-byobu-5.127...
```
