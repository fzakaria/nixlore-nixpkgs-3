From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: Allow mutable shells for declarative users
Date: Fri, 30 Aug 2019 19:02:43 +0000
Message-ID: <41966.c526713360@nixpkgs.nixlore.dev>
In-Reply-To: <41966@nixpkgs.nixlore.dev>
References: <41966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41966#issuecomment-526713360
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only works together with #51270 ?

I assume, I can get both behaviours? Declarative users, who can't change their login shell and declarative users, who can change their login shell? How to select between those behaviours (if both are present.)
