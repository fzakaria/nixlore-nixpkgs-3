From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Ocaml enhancements
Date: Fri, 15 May 2015 16:02:47 +0000
Message-ID: <7823.c102448550@nixpkgs.nixlore.dev>
In-Reply-To: <7823@nixpkgs.nixlore.dev>
References: <7823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7823#issuecomment-102448550
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl this should address your existing comments. A few things to note. I added one more package (jingoo) als renamed ocaml_sexplib to sexplib (your herelib comment struck home and the whole sexplib thing bothered me). Also I noticed that I had duplicated ipaddr, I missed that there was an existing package named ocaml_ipaddr. I merged those in the ipaddr commit.
