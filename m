From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP extend gitolite module to allow declarative configuration.
Date: Sun, 31 May 2015 18:42:36 +0000
Message-ID: <7949.c107232927@nixpkgs.nixlore.dev>
In-Reply-To: <7949@nixpkgs.nixlore.dev>
References: <7949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7949#issuecomment-107232927
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you remove a repo from your nix-config it just gets removed in the gitolite.conf. The data is still in the dataDir but cant be accessed.
