From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/azure: improve azure module, add new maintainer scripts/examples/demo
Date: Sun, 29 Mar 2020 20:54:53 +0000
Message-ID: <78827.c605699958@nixpkgs.nixlore.dev>
In-Reply-To: <78827@nixpkgs.nixlore.dev>
References: <78827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827#issuecomment-605699958
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know this works and would prefer to merge as-is. If you want to revise it and remove `azcopy`, _and_ you can make it so I can safely just look away during the storage account part (maybe even clean it up), then that seems reasonable. But I'm pretty resolved that the right fix is Azure-CLI fixing SAS Blob uploads... [Azure/azure-cli#10192](https://github.com/Azure/azure-cli/issues/10192)

That's fair, I'll open a new PR with a `azcopy`less version
