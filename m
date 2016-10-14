From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs-webkit
Date: Fri, 14 Oct 2016 09:08:37 +0000
Message-ID: <16199.c253748148@nixpkgs.nixlore.dev>
In-Reply-To: <16199@nixpkgs.nixlore.dev>
References: <16199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16199#issuecomment-253748148
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh You mean putting a custom python version to the `propagatedBuildInputs` of the emacs derivation? But wouldn't that mean you have to build Emacs on your own? (no binary cache)
