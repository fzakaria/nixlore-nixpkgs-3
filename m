From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 1.16.1 -> 1.16.2
Date: Sun, 17 Jun 2018 16:17:49 +0000
Message-ID: <41963.c397889620@nixpkgs.nixlore.dev>
In-Reply-To: <41963@nixpkgs.nixlore.dev>
References: <41963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41963#issuecomment-397889620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41963&attempt_id=5bfa58e7-13f9-4cb8-8cca-7ec69e84b461)

Attempted: autofs5

Partial log (click to expand)
```
shrinking /nix/store/8n5gsr0jb52j5szbpz5xalgpmcvhyqld-autofs-5.1.4/lib/autofs/lookup_multi.so
shrinking /nix/store/8n5gsr0jb52j5szbpz5xalgpmcvhyqld-autofs-5.1.4/lib/autofs/lookup_userhome.so
shrinking /nix/store/8n5gsr0jb52j5szbpz5xalgpmcvhyqld-autofs-5.1.4/lib/autofs/lookup_program.so
shrinking /nix/store/8n5gsr0jb52j5szbpz5xalgpmcvhyqld-autofs-5.1.4/lib/autofs/lookup_file.so
shrinking /nix/store/8n5gsr0jb52j5szbpz5xalgpmcvhyqld-autofs-5.1.4/sbin/automount
gzipping man pages under /nix/store/8n5gsr0jb52j5szbpz5xalgpmcvhyqld-autofs-5.1.4/share/man/
patching script interpreter paths in /nix/store/8n5gsr0jb52j5szbpz5xalgpmcvhyqld-autofs-5.1.4
checking for references to /build in /nix/store/8n5gsr0jb52j5szbpz5xalgpmcvhyqld-autofs-5.1.4...
moving /nix/store/8n5gsr0jb52j5szbpz5xalgpmcvhyqld-autofs-5.1.4/sbin/* to /nix/store/8n5gsr0jb52j5szbpz5xalgpmcvhyqld-autofs-5.1.4/bin
/nix/store/8n5gsr0jb52j5szbpz5xalgpmcvhyqld-autofs-5.1.4
```
