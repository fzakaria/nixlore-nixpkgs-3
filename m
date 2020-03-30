From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: do not invoke wrapProgram directly, make a wrapProgramsHook
Date: Mon, 30 Mar 2020 17:55:14 +0000
Message-ID: <78792.c606149062@nixpkgs.nixlore.dev>
In-Reply-To: <78792@nixpkgs.nixlore.dev>
References: <78792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78792#issuecomment-606149062
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not change makeWrapper to also inspect the manifest?

(I guess I just like runtime/after-the-fact introspection; could we put the manifest in the nix-support directory anyway? (I think that's where this kind of stuff goes right?) 
Is it just me or have people been reluctant to expose more things in nix-support?
It can't hurt to have the information in there anyway?)
