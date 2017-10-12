From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PythonMagick can't be imported after installation.
Date: Thu, 12 Oct 2017 20:13:09 +0000
Message-ID: <30357.c336252468@nixpkgs.nixlore.dev>
In-Reply-To: <30357@nixpkgs.nixlore.dev>
References: <30357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30357#issuecomment-336252468
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may prefer to use instead `nix-shell -A`, e.g. `nix-shell -A python3.pkgs.PythonMagick`. In that shell you can go through the phases manually but you'll likely want to run `genericBuild` there.
