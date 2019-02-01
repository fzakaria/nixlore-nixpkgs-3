From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: init
Date: Fri, 01 Feb 2019 19:55:04 +0000
Message-ID: <54693.c459847770@nixpkgs.nixlore.dev>
In-Reply-To: <54693@nixpkgs.nixlore.dev>
References: <54693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54693#issuecomment-459847770
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fusion809 `appimageTools` is meant to be used to package/wrap an AppImage file, so you'd use it from a Nix file, not nix-env. See #54696 for an example of how it can be used. Such an expression could live in nixpkgs, or in your overlay, and the result could then be installed as usual (nix-env, configuration.nix, etc.).
