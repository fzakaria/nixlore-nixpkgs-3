From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transient test failures
Date: Tue, 26 Apr 2016 16:31:55 +0000
Message-ID: <14733.c214803303@nixpkgs.nixlore.dev>
In-Reply-To: <14733@nixpkgs.nixlore.dev>
References: <14733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14733#issuecomment-214803303
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nope, this was a directory listing on the exact same dbus derivation, and the host /nix/store was mounted to the guest, the filesystems should be 100% identical
