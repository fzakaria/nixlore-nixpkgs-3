From: "cyraxjoe" <cyraxjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox: libgcc_s.so.1 must be installed for pthread_cancel to work.
Date: Tue, 29 May 2018 22:11:24 +0000
Message-ID: <41034.c392963387@nixpkgs.nixlore.dev>
In-Reply-To: <41034@nixpkgs.nixlore.dev>
References: <41034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41034#issuecomment-392963387
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: maybe some additional details might help.

I'm using 18.03, and I did had the issue that I mentioned (had an empty `/lib64` for some reason).

Have you inspected the chroot environment that the package creates in the nix store? You can see where is by looking into the `dropbox` wrapper that the nix package creates.
