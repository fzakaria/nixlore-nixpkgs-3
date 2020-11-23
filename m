From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual: document the canonical files in `/nix-support`
Date: Mon, 23 Nov 2020 08:54:35 +0000
Message-ID: <46141.c732020393@nixpkgs.nixlore.dev>
In-Reply-To: <46141@nixpkgs.nixlore.dev>
References: <46141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46141#issuecomment-732020393
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The question was too vague. By nix's DB was meant two things; Nix's database (first degree of understanding, but unlikely since that is a very core part of nix), and the nix attributes which surround the derivation. Essentially, the question really should be, why isn't this data available at eval-time? It seems more useful there. So perhaps a better alternative is to move them to `passthru` attribute?
