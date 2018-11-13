From: "selaux" <selaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: init at 11.5.0
Date: Tue, 13 Nov 2018 14:20:13 +0000
Message-ID: <48911.c438282230@nixpkgs.nixlore.dev>
In-Reply-To: <48911@nixpkgs.nixlore.dev>
References: <48911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48911#issuecomment-438282230
X-GitHub-Login: selaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Increasing timeouts does not work for me either. Here is a build log of a failing build using `nix-build --timeout 7200  -A nodejs-11_x .`: https://gist.github.com/selaux/aa517b4798fa27acb2b915dc22b9a72a
