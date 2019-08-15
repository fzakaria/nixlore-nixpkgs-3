From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackagesNg.emacsql-sqlite: Build sqlite binary
Date: Thu, 15 Aug 2019 05:39:52 +0000
Message-ID: <66642.c521521030@nixpkgs.nixlore.dev>
In-Reply-To: <66642@nixpkgs.nixlore.dev>
References: <66642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66642#issuecomment-521521030
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently this actually doesn't fully work, the binary is there in the result, but the elisp code doesn't find it. I think I know why and working on it. So no merge yet.

Ok, heard that it may be a good idea to override the right package. It works now :)
