From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add trusted computing components
Date: Sat, 05 Apr 2014 20:38:02 +0000
Message-ID: <2129.c39650132@nixpkgs.nixlore.dev>
In-Reply-To: <2129@nixpkgs.nixlore.dev>
References: <2129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2129#issuecomment-39650132
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your nixos options don't have types, can you add them? See `lib/types.nix` for the list of currently defined types, and most modern modules should have types for option definitions.
