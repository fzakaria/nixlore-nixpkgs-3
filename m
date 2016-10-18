From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-optimise.timer empty
Date: Tue, 18 Oct 2016 16:21:22 +0000
Message-ID: <19610.c254561177@nixpkgs.nixlore.dev>
In-Reply-To: <19610@nixpkgs.nixlore.dev>
References: <19610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19610#issuecomment-254561177
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it was very recently added. I don't think we need anything in `[Unit]`. It should run `nix-optimise.service` which you can view with `systemctl cat nix-optimise.service`.
