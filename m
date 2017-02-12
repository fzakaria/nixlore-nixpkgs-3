From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: openssl / libcrypto error
Date: Sun, 12 Feb 2017 21:07:25 +0000
Message-ID: <20726.c279249060@nixpkgs.nixlore.dev>
In-Reply-To: <20726@nixpkgs.nixlore.dev>
References: <20726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20726#issuecomment-279249060
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yochai Are you just launching it normally through steam, using the steam package from nixos-unstable?

Could you check the symbols as I mentioned in https://github.com/NixOS/nixpkgs/pull/20721#issuecomment-263156965?  Could you also grep for `ENGINE_load_builtin_engines`?
