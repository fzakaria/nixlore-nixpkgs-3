From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.7 venv fails to create a venv
Date: Tue, 14 Jan 2020 17:31:54 +0000
Message-ID: <77614.c574286902@nixpkgs.nixlore.dev>
In-Reply-To: <77614@nixpkgs.nixlore.dev>
References: <77614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77614#issuecomment-574286902
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just confirmed it works on release-19.09

please do 
```
nix-channels --update
sudo !!
```
to update your nixpkgs and nixos channels
