From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Haskell] Handle custom setup dependencies
Date: Sat, 16 Jul 2016 14:51:04 +0000
Message-ID: <16998.c233133880@nixpkgs.nixlore.dev>
In-Reply-To: <16998@nixpkgs.nixlore.dev>
References: <16998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16998#issuecomment-233133880
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understood, thank you.
In this case, the custom setup script generates haskell bindings from cairo-gobject library, therefore the "external" dependency at setup time looks legitimate to me. I'll check with `gi-cairo` maintainers.
