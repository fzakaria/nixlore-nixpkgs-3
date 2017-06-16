From: "jazmit" <jazmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: allow use of ports < 1024
Date: Fri, 16 Jun 2017 22:18:06 +0000
Message-ID: <26632.c309147184@nixpkgs.nixlore.dev>
In-Reply-To: <26632@nixpkgs.nixlore.dev>
References: <26632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26632#issuecomment-309147184
X-GitHub-Login: jazmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`find /run -iname turnserver` doesn't turn up anything, and after deleting the  `RuntimeDirectory` directive and redeploying everything still works fine.  Perhaps I could remove the directive as part of this PR?
