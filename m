From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slack: 3.4.2 -> 4.0.0
Date: Sun, 21 Jul 2019 16:24:33 +0000
Message-ID: <65084.c513568097@nixpkgs.nixlore.dev>
In-Reply-To: <65084@nixpkgs.nixlore.dev>
References: <65084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65084#issuecomment-513568097
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut Indeed I don't think there should be any inline CSS in there since this part is supposed to work for any theme. The actual theme is here though:

https://github.com/NixOS/nixpkgs/blob/500325de6b3140a1c8887ff6bd035ded16eaeba0/pkgs/applications/networking/instant-messengers/slack/dark-theme.nix#L12
