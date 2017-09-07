From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos forwardports not working for me
Date: Thu, 07 Sep 2017 06:52:39 +0000
Message-ID: <28721.c327704615@nixpkgs.nixlore.dev>
In-Reply-To: <28721@nixpkgs.nixlore.dev>
References: <28721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28721#issuecomment-327704615
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like with everything set correctly, it will only work on the external interface.  Is there a a reason we dont add those other routes here https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/nat.nix#L43
