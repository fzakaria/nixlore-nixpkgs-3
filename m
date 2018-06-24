From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpcs3: 0.0.4-8032 -> 0.0.5-6980
Date: Sun, 24 Jun 2018 21:13:06 +0000
Message-ID: <41414.c399788051@nixpkgs.nixlore.dev>
In-Reply-To: <41414@nixpkgs.nixlore.dev>
References: <41414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41414#issuecomment-399788051
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji Yes, but it seems to be related to the update of the git package instead of the hash mismatch error when leaving leaveDotGit enabled.
The new git version might be breaking the `nix-prefetch-git` script.
