From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cask install doesn't install deps already installed by nix
Date: Sat, 21 Oct 2017 15:00:17 +0000
Message-ID: <30567.c338408513@nixpkgs.nixlore.dev>
In-Reply-To: <30567@nixpkgs.nixlore.dev>
References: <30567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30567#issuecomment-338408513
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wondering if maybe `fixupPhase` for patching shebangs is a better solution, and why it doesn't already fix it.
