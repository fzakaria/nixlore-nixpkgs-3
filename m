From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jupyterhub-ldapauthenticator: init at 1.1
Date: Sun, 25 Feb 2018 18:11:33 +0000
Message-ID: <35467.c368330886@nixpkgs.nixlore.dev>
In-Reply-To: <35467@nixpkgs.nixlore.dev>
References: <35467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35467#issuecomment-368330886
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda - I applied the requested changes. I didn't use the `disabled = !isPy3k` because the github page for the package says this could in principle work on python2 but simply wasn't tested.
