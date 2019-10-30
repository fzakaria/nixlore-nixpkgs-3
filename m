From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] iwd: 0.22 -> 1.0
Date: Wed, 30 Oct 2019 20:23:07 +0000
Message-ID: <72321.c548095952@nixpkgs.nixlore.dev>
In-Reply-To: <72321@nixpkgs.nixlore.dev>
References: <72321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72321#issuecomment-548095952
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and if we currently do much for generating config, they changed the keys to be camelcase and often rewording.  It's not suitable for nixpkgs master yet, but my iwd module has a bit more beef in this area, and demonstrates what I mean:

https://github.com/dtzWill/nixpkgs/commit/57b8f5e7a52e8bd7362773a4ad75cb42f3e3b997#diff-90906f69858d618dcfe8c39518f69a6e
