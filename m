From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imperative containers broken on 18.03/nixos-unstable
Date: Tue, 17 Jul 2018 09:32:03 +0000
Message-ID: <40355.c405520729@nixpkgs.nixlore.dev>
In-Reply-To: <40355@nixpkgs.nixlore.dev>
References: <40355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40355#issuecomment-405520729
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So how should the container connect to the host's nix-daemon? Docs read like it's only possbile to connect over ssh, or could you expose it as a file-based socket too?
