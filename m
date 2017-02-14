From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Tue, 14 Feb 2017 15:43:01 +0000
Message-ID: <22764.c279743539@nixpkgs.nixlore.dev>
In-Reply-To: <22764@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#issuecomment-279743539
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok you mean placing the `replaces = [ ... ];` in `./postgresql.nix` itself. Then the name makes more sense indeed. I guess I would still prefer a name which describes what operational effect it has instead of the intended application. However, I don't care that much about it. 

Regardless of name, it would be cool to have this feature!
