From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: cleanup files no longer needed
Date: Thu, 10 Nov 2016 21:06:28 +0000
Message-ID: <20212.c259807510@nixpkgs.nixlore.dev>
In-Reply-To: <20212@nixpkgs.nixlore.dev>
References: <20212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20212#issuecomment-259807510
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because node 0.10 (which had reached end of LTS) has been removed from master [1] but is still on the 16.09 branch [2].
[1] https://github.com/NixOS/nixpkgs/commit/162c65fc87d8e0fc450d2f95dda3f7b3b91987a2
[2] https://github.com/NixOS/nixpkgs-channels/tree/nixos-16.09/pkgs/development/web/nodejs
