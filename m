From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Optcomp (and probably other camlp4 users) does not compile with ocaml 4.02
Date: Fri, 10 Oct 2014 18:54:50 +0000
Message-ID: <4398.c58700589@nixpkgs.nixlore.dev>
In-Reply-To: <4398@nixpkgs.nixlore.dev>
References: <4398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4398#issuecomment-58700589
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think this issue belongs to nixpkgs. As you noticed, the problem comes from optcomp or oasis or ocamlbuild: the build instruction they generate are wrong. So you should report the issue there.
