From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Sat, 03 Mar 2018 15:16:50 +0000
Message-ID: <33673.c370154788@nixpkgs.nixlore.dev>
In-Reply-To: <33673@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#issuecomment-370154788
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my configuration (the password is "test", change it):
```nix
  services.jupyter = {
    enable = true;
    port = 8123;
    notebookDir = "/var/www/jupyter";
    password = "'sha1:1b961dc713fb:88483270a63e57d18d43cf337e629539de1436ba'";
  };
```
