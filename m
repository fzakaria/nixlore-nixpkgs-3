From: "g00nix" <g00nix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot create a thin volume
Date: Mon, 25 Dec 2017 13:28:22 +0000
Message-ID: <14394.c353869663@nixpkgs.nixlore.dev>
In-Reply-To: <14394@nixpkgs.nixlore.dev>
References: <14394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14394#issuecomment-353869663
X-GitHub-Login: g00nix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was an issue for me when using cinder on openstack. However, it got fixed by manually installing thin-provisioning-tools.
