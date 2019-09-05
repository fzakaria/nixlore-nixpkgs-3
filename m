From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: s/GTK+/GTK/g
Date: Thu, 05 Sep 2019 22:46:39 +0000
Message-ID: <68031.c528620738@nixpkgs.nixlore.dev>
In-Reply-To: <68031@nixpkgs.nixlore.dev>
References: <68031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68031#issuecomment-528620738
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you want to do https://github.com/NixOS/nixpkgs/pull/68031/commits/ebb66ee928afc45d42db0bcf178b72e72d85fe18 and derivation rename on staging (another PR)?

We can merge just the 
```
Remove all references to gtk+ in documentation, package descriptions, and comments.
```
easily to master.
