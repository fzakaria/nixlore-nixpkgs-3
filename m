From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gphoto2: insufficient permissions (includes workaround)
Date: Mon, 26 Dec 2016 09:00:28 +0000
Message-ID: <21420.c269187076@nixpkgs.nixlore.dev>
In-Reply-To: <21420@nixpkgs.nixlore.dev>
References: <21420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21420#issuecomment-269187076
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@league you can graft a `programs` module, which does exactly the steps above to fix this in long term.
I did something similar for adb: `nixpkgs/nixos/modules/programs/adb.nix`
