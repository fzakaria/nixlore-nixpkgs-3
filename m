From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When creating a bridge interface, the bridge doesn't appear
Date: Sun, 19 Jun 2016 05:43:09 +0000
Message-ID: <16230.c226980822@nixpkgs.nixlore.dev>
In-Reply-To: <16230@nixpkgs.nixlore.dev>
References: <16230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16230#issuecomment-226980822
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst, is that the real fix though? Since multi-user.target depends on network.target itself, isn't this expected to work without adding the extra relationship? It seems redundant I think, doesn't it?
