From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SML/NJ does not compile on Mac
Date: Mon, 06 Jun 2016 23:55:41 +0000
Message-ID: <16018.c224123748@nixpkgs.nixlore.dev>
In-Reply-To: <16018@nixpkgs.nixlore.dev>
References: <16018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16018#issuecomment-224123748
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce, but haven't been able to fix this yet. SML/NJ needs to build as a 32bit executable, and we're missing some basic symbols.
