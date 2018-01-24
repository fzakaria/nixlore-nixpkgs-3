From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrapping Nix to custom location fails
Date: Wed, 24 Jan 2018 16:59:57 +0000
Message-ID: <34236.c360201637@nixpkgs.nixlore.dev>
In-Reply-To: <34236@nixpkgs.nixlore.dev>
References: <34236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34236#issuecomment-360201637
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling sandbox allows building. `getopt` is provided by `busybox` which is listed in `sandbox-paths` though.
