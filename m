From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] users-groups: add skel support via environment.etc.skel
Date: Tue, 24 Mar 2020 18:09:26 +0000
Message-ID: <78648.c603418420@nixpkgs.nixlore.dev>
In-Reply-To: <78648@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648#issuecomment-603418420
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I believe the scope of your request is to make it more declarative, but still just for **initialization** of a user's home directory with `createHome`? I'm mentioning this because I remembered home-manager's `home.file` https://github.com/rycee/home-manager/blob/master/modules/files.nix.
