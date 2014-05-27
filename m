From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding SweetHome3D, TexturesLibraryEditor, FurnitureLibraryEditor
Date: Tue, 27 May 2014 18:05:59 +0000
Message-ID: <2278.c44312772@nixpkgs.nixlore.dev>
In-Reply-To: <2278@nixpkgs.nixlore.dev>
References: <2278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2278#issuecomment-44312772
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I can't start it.

```
Java 3D: implicit antialiasing enabled
#
# There is insufficient memory for the Java Runtime Environment to continue.
# pthread_getattr_np
# An error report file with more information is saved as:
# /home/admin/nix/nixpkgs-work/hs_err_pid32257.log
pure virtual method called
cannot allocate memory for thread-local data: ABORT
```

At the starting moment I had over 2GB free RAM and several GB free swap. Any ideas?
