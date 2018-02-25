From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterhub-ldapauthenticator: init at 1.1
Date: Sun, 25 Feb 2018 09:23:16 +0000
Message-ID: <35467.c368295086@nixpkgs.nixlore.dev>
In-Reply-To: <35467@nixpkgs.nixlore.dev>
References: <35467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35467#issuecomment-368295086
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build python3.pkgs.jupyterhub-ldapauthenticator

@ixxie You might want to add `disabled = !isPy3k`.
