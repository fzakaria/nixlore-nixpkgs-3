From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC compilation results are not deterministic
Date: Wed, 14 Jan 2015 18:23:16 +0000
Message-ID: <3851.c69964419@nixpkgs.nixlore.dev>
In-Reply-To: <3851@nixpkgs.nixlore.dev>
References: <3851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3851#issuecomment-69964419
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC team is not working on a fix AFAIK, I was ;). Correct that 7.10 improves situation a lot. The biggest issue I can predict is if two different boxes build their own GHC which will happen with 7.8.x or older and result in different core lib ABIs.

For all the other ABI failures, I kindly request that I'm forwarded the store path contents, build logs and basically everything people can.
