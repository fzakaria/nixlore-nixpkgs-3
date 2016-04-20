From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graph-tool: 2.12 -> 2.16
Date: Wed, 20 Apr 2016 12:38:51 +0000
Message-ID: <14848.c212407152@nixpkgs.nixlore.dev>
In-Reply-To: <14848@nixpkgs.nixlore.dev>
References: <14848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14848#issuecomment-212407152
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sha256 attribute is a sha256 string base encoded. You can use nix-prefetch-url to get the hash or use the build log. Tested at this end, I get this hash: `03b1pmh2gvsgyq491gvskx8fwgqy9k942faymdnhwpbbbfhx911p`.
