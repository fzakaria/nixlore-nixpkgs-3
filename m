From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: 1.0.0-errata1 -> 2.0.0
Date: Fri, 22 May 2020 21:25:53 +0000
Message-ID: <88439.c632914559@nixpkgs.nixlore.dev>
In-Reply-To: <88439@nixpkgs.nixlore.dev>
References: <88439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88439#issuecomment-632914559
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej-nixos did you test your changes and will you merge this PR? Please don't just add commits without any comment.

And FYI: Building shared libraries should probably be tested on Darwin again as this apparently caused problems in the past: https://github.com/NixOS/nixpkgs/commit/d349cfee88384b4cc353dba8d1154f230520bcc4
