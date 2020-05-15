From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add agda-pkg
Date: Fri, 15 May 2020 15:40:23 +0000
Message-ID: <87897.c629321524@nixpkgs.nixlore.dev>
In-Reply-To: <87897@nixpkgs.nixlore.dev>
References: <87897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87897#issuecomment-629321524
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't believe that agda-pkg has any sort of version control. In particular most the commits it retrieves won't work on Agda 2.6.1

Yes, I think you're right (don't know for sure though). It uses the package index under https://github.com/agda/package-index/, which doesn't have anything like a mutually compatible package set, or dependency resolution.
