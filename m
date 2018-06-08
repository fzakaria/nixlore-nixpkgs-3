From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: explain assert condition -> package != null;
Date: Fri, 08 Jun 2018 06:44:22 +0000
Message-ID: <41650.c395664578@nixpkgs.nixlore.dev>
In-Reply-To: <41650@nixpkgs.nixlore.dev>
References: <41650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41650#issuecomment-395664578
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. Now I know that the whole tail expression after assert in those cases is a resulting expression if the whole `e1 - > e2`is true.

OK, thank you.
