From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plans for a JEOS for NixOS
Date: Fri, 30 May 2014 10:59:49 +0000
Message-ID: <2792.c44638947@nixpkgs.nixlore.dev>
In-Reply-To: <2792@nixpkgs.nixlore.dev>
References: <2792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2792#issuecomment-44638947
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you require the "minimal" profile it will build the system without x11. 
I've been building some images and in compressed qcow2 form they're about 300mb. Still too big? They have only what's needed to run nix and nixos.
