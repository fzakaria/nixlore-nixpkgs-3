From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell breaks if bash is in scope
Date: Sun, 12 Nov 2017 05:22:11 +0000
Message-ID: <29960.c343714430@nixpkgs.nixlore.dev>
In-Reply-To: <29960@nixpkgs.nixlore.dev>
References: <29960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29960#issuecomment-343714430
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looks like https://github.com/NixOS/nix/commit/c94f3d5575d7af5403274d1e9e2f3c9d72989751 fixed it
