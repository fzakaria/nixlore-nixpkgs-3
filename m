From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make nix-modules available when defining user environments.
Date: Tue, 14 Oct 2014 05:41:13 +0000
Message-ID: <4493.c58992791@nixpkgs.nixlore.dev>
In-Reply-To: <4493@nixpkgs.nixlore.dev>
References: <4493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-58992791
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't configuration modules and an overloaded NIX_PATH provide the same functionality as this PR, i.e. adding something like `NIX_PATH="myuserdefaults=$MY_USER_DEFAULT_NIX_PATH:$NIX_PATH" nix-env -iA attr`?
