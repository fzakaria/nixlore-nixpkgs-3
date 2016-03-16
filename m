From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Wed, 16 Mar 2016 02:54:26 +0000
Message-ID: <7696.c197127452@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-197127452
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seemed to work for me: `services.xserver.videoDrivers = [ "nvidiaBeta" ];`
