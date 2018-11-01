From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terraform.withPlugins does not work anymore
Date: Thu, 01 Nov 2018 09:41:00 +0000
Message-ID: <49316.c434986581@nixpkgs.nixlore.dev>
In-Reply-To: <49316@nixpkgs.nixlore.dev>
References: <49316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49316#issuecomment-434986581
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works fine. I was using it incorrectly.

For the curious cat who runs into issues:
```
 nix-shell -p 'terraform.withPlugins (p: [p.digitalocean])'
```
