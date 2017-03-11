From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we undeprecate/unlock the wiki?
Date: Sat, 11 Mar 2017 00:47:44 +0000
Message-ID: <22599.c285824006@nixpkgs.nixlore.dev>
In-Reply-To: <22599@nixpkgs.nixlore.dev>
References: <22599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22599#issuecomment-285824006
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an idea, if we go for a cookbook, a way to structure and manage its content could be to have a `meta.cookbook` attribute for modules and packages in a similar fashion to modules `meta.doc`.

This will allow to automatically generate the full cookbook like the manual.
But also a command could be added to generate and open the cookbook for a specific package or module on the fly, eg `nix-doc xserver`. (I do a similar thing for a nix based toy project, so can share the code if someone is interested)
That could be especially useful if there are a lot of content in the cookbook.

(Sorry for being a little off topic.)
