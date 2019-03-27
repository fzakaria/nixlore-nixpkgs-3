From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nilfs-utils: force malloc(0) realloc(0) to be valid
Date: Wed, 27 Mar 2019 08:31:07 +0000
Message-ID: <58056.c477035636@nixpkgs.nixlore.dev>
In-Reply-To: <58056@nixpkgs.nixlore.dev>
References: <58056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58056#issuecomment-477035636
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c Yes it is libc-dependent. The only difference is, that in the non-crosscompiling builds, autotools can interfere the right value at buildtime. For now we could set this value for libc's where we tested the value.
