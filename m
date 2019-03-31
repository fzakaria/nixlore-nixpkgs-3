From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide a texlive collection with everything needed by sphinx
Date: Sun, 31 Mar 2019 09:26:42 +0000
Message-ID: <58571.c478325791@nixpkgs.nixlore.dev>
In-Reply-To: <58571@nixpkgs.nixlore.dev>
References: <58571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58571#issuecomment-478325791
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn’t know about `passthru`, but I think it is precisely what I had in mind: Not a dependency that everyone that installs Sphinx has to install, but easily can opt into.
