From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 0.14 -> 0.16
Date: Wed, 15 Jun 2016 16:28:06 +0000
Message-ID: <16239.c226242565@nixpkgs.nixlore.dev>
In-Reply-To: <16239@nixpkgs.nixlore.dev>
References: <16239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16239#issuecomment-226242565
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why remove bind_port/unsecure_bind_port ? It's still supported by synapse along with listeners. Having both would be really nice, as it'd avoid breaking existing installations of synapse :)

Also, you're mixing up spaces and tabs. It makes reading the nix file in my editor a bit painful.

Otherwise it looks nice. Trying to update my local install right now.
