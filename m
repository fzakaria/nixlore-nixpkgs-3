From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add system.unsafeOverrides to quick replace system dependencies
Date: Fri, 06 Jun 2014 12:59:42 +0000
Message-ID: <2837.c45333614@nixpkgs.nixlore.dev>
In-Reply-To: <2837@nixpkgs.nixlore.dev>
References: <2837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2837#issuecomment-45333614
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

securityOverrides? It's just it might not necessarily be a security override. The "unsafe" is much because it overwrites the hashes in the derivations, if I understood it correctly, not sure how safe it is. Also because it requires the name to be of the same length.
Maybe impureOverrides?
