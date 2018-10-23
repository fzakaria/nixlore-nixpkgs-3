From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17, add NixOS module
Date: Tue, 23 Oct 2018 16:26:28 +0000
Message-ID: <48289.c432320295@nixpkgs.nixlore.dev>
In-Reply-To: <48289@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289#issuecomment-432320295
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why it has to be judged on module-to-module basis. It has a few general benefits that I've listed above. Deciding on case-by-case basis will inevitably cause friction downstream, because we won't be able to predict all use cases, and the option itself is trivial and adds three lines of Nix code.
