From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] teamviewer: 13.1.3026 -> 14.1.3399
Date: Sat, 19 Jan 2019 07:43:12 +0000
Message-ID: <54259.r194348343@nixpkgs.nixlore.dev>
In-Reply-To: <54259@nixpkgs.nixlore.dev>
References: <54259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54259#pullrequestreview-194348343
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In `all-packages.nix` call `teamviewer` with `libsForQt56.callPackage`.
```
teamviewer = libsForQt56.callPackage ...
```
