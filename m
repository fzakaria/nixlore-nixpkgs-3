From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate should support nix-shell features
Date: Tue, 02 Jun 2020 10:14:19 +0000
Message-ID: <37945.c637440081@nixpkgs.nixlore.dev>
In-Reply-To: <37945@nixpkgs.nixlore.dev>
References: <37945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37945#issuecomment-637440081
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main question is where the right place for this functionality is. Making progress in nixpkgs is more challenging. @andir is working on shell support in crate2nix: https://github.com/kolloch/crate2nix/pull/135
