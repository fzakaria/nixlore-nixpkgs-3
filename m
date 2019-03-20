From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudatoolkit not able to build on recent versions of release-19.03 and master
Date: Wed, 20 Mar 2019 06:34:20 +0000
Message-ID: <57939.c474704668@nixpkgs.nixlore.dev>
In-Reply-To: <57939@nixpkgs.nixlore.dev>
References: <57939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57939#issuecomment-474704668
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats unfortunate. It seems that there is some python impurity leaking into the build. I only tested it with sandboxing enabled.
