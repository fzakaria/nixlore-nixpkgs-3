From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] rust uplift for 17.03
Date: Fri, 30 Jun 2017 10:31:37 +0000
Message-ID: <26970.c312234023@nixpkgs.nixlore.dev>
In-Reply-To: <26970@nixpkgs.nixlore.dev>
References: <26970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26970#issuecomment-312234023
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qknight actually the original motivation was a mix of being able to describe dependencies in such a brief manner but also to facilitate incremental recompilation which is achieved by "builds all single dependencies" then "then links them all with the project object into the final ELF binary". Primarily the incremental compilation.
