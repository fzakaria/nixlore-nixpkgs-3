From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fortify hardening still overrides debug builds in many cases
Date: Wed, 05 Apr 2023 13:22:13 +0000
Message-ID: <60919.c1497478658@nixpkgs.nixlore.dev>
In-Reply-To: <60919@nixpkgs.nixlore.dev>
References: <60919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60919#issuecomment-1497478658
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just putting this here since it backlinks to the old issue. This behavior impacts people working with Go as well, I have to disable fortify to make `delve` debugger work in vscode. https://github.com/go-delve/delve/issues/3085

I don't know the infrastructure good enough to decide if the "unable to run delve" should be another issue on its own
