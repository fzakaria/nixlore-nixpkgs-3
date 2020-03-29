From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Sun, 29 Mar 2020 13:25:24 +0000
Message-ID: <83479.c605635274@nixpkgs.nixlore.dev>
In-Reply-To: <83479@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#issuecomment-605635274
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I updated the PR. The SSL cert handling was modeled after [the syncthing module](https://github.com/NixOS/nixpkgs/blob/d04396da8bf320f41a2bd939f2f4eb83a586b3b2/nixos/modules/services/networking/syncthing.nix#L470). 

Let me know what you think!
