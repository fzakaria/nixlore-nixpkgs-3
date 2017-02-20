From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ocaml-cow & update needed ocaml-packages (especially async_ssl related stuff)
Date: Mon, 20 Feb 2017 16:38:54 +0000
Message-ID: <22967.c281126266@nixpkgs.nixlore.dev>
In-Reply-To: <22967@nixpkgs.nixlore.dev>
References: <22967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22967#issuecomment-281126266
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I misunderstood what the problem with core was, I haven't fixed it. I think we should drop packages which only compile with caml 4.01 (here, it seems trv is the one causing trouble).
