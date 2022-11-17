From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: support specifying location of public keys for ssh transport
Date: Thu, 17 Nov 2022 14:15:04 +0000
Message-ID: <4004.c1318702019@nixpkgs.nixlore.dev>
In-Reply-To: <4004@nixpkgs.nixlore.dev>
References: <4004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4004#issuecomment-1318702019
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documenting for posterity that `fetchgitPrivate` was removed in favor of `builtins.fetchGit`.  See: https://github.com/NixOS/nixpkgs/commit/e578b8499f9e49441d9761875659381f95975fee
