From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme timeout because services.nginx takes time to start
Date: Thu, 05 Mar 2020 22:25:05 +0000
Message-ID: <81842.c595477936@nixpkgs.nixlore.dev>
In-Reply-To: <81842@nixpkgs.nixlore.dev>
References: <81842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81842#issuecomment-595477936
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making a note that `httpd` has the same code and presumably the same issue so any fix on `nginx` should likely be ported to `httpd`.
