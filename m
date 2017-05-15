From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gensim: added Gensim 2.1.0 and related tools
Date: Mon, 15 May 2017 15:44:15 +0000
Message-ID: <25804.c301515548@nixpkgs.nixlore.dev>
In-Reply-To: <25804@nixpkgs.nixlore.dev>
References: <25804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25804#issuecomment-301515548
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I now noticed one aspect that has to be fixed. Your expressions are in files named after the package. Instead, the rule is to put them in a folder, named after the package.
