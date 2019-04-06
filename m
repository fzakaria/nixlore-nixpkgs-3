From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 1.1.0 -> 1.1.1
Date: Sat, 06 Apr 2019 09:34:36 +0000
Message-ID: <59022.r223535244@nixpkgs.nixlore.dev>
In-Reply-To: <59022@nixpkgs.nixlore.dev>
References: <59022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59022#pullrequestreview-223535244
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`deps.nix`  needs updating as well since `go.mod` was updated recently:
https://github.com/syncthing/syncthing/commit/73fa7a6e5bdbfdda8f988625b016db5eef4e6672
