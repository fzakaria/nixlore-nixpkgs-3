From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twitter-color-emoji: build with python3
Date: Wed, 30 Oct 2019 12:10:22 +0000
Message-ID: <72272.c547871219@nixpkgs.nixlore.dev>
In-Reply-To: <72272@nixpkgs.nixlore.dev>
References: <72272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72272#issuecomment-547871219
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Maybe this is because the `python.withPackages` becomes a shebang and that doesn't work on darwin?
