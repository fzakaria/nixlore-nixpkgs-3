From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gogs: init at v0.9.97
Date: Sun, 16 Oct 2016 09:17:23 +0000
Message-ID: <19361.c254036222@nixpkgs.nixlore.dev>
In-Reply-To: <19361@nixpkgs.nixlore.dev>
References: <19361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19361#issuecomment-254036222
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Yes/No. After an update, the hooks will use the old Gogs version until the user does `nix-collect-garbage`, and then it will fail.
