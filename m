From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.0.1: Loading temp shared object failed
Date: Mon, 10 Oct 2016 20:23:53 +0000
Message-ID: <18558.c252735982@nixpkgs.nixlore.dev>
In-Reply-To: <18558@nixpkgs.nixlore.dev>
References: <18558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18558#issuecomment-252735982
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk, do we have `bindnow`-related errors in packages other than `opencv`? I think it makes sense to disable the feature if it's incompatible with the Haskell linking system _per-se_, but I don't know whether that's really the case. Are you aware of other packages having this issue?
