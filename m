From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: munin-node.extraPlugins internAndFixPlugins breaks already "fixed" plugins
Date: Sun, 22 Aug 2021 11:31:18 +0000
Message-ID: <86130.c903254409@nixpkgs.nixlore.dev>
In-Reply-To: <86130@nixpkgs.nixlore.dev>
References: <86130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86130#issuecomment-903254409
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem with SNMP plugins that come with munin. I think we should require that the plugins supplied to `extraPlugins` are already patched, which is easy enough to do with `runCommand`.
