From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IndexDB still broken on Firefox 71
Date: Sun, 05 Jan 2020 11:33:01 +0000
Message-ID: <76899.c570903009@nixpkgs.nixlore.dev>
In-Reply-To: <76899@nixpkgs.nixlore.dev>
References: <76899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76899#issuecomment-570903009
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `home-manager -I nixpkgs=$NIXPKGS switch` with the new patch and it still failed.

So the upstream patch is not enough to resolve this.
