From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add optional Jupyter kernelspec options from the spec
Date: Fri, 22 Feb 2019 13:12:19 +0000
Message-ID: <55989.c466391755@nixpkgs.nixlore.dev>
In-Reply-To: <55989@nixpkgs.nixlore.dev>
References: <55989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55989#issuecomment-466391755
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does this look? There's still a little messiness from converting Nix's camel-case to Jupyter's snake-case.

(I'm guessing there's a "list contains" function somewhere to use with the filtering but I couldn't find it. Is there a more idiomatic Nix way to do this?)
