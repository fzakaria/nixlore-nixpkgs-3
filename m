From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 16 Aug 2026 16:19:45 +0000
Message-ID: <553364.c5308411618@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#issuecomment-5308411618
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816161945.8vI8zoaNE0h_ei3jeV5ai5En-0Or6fFpwVxcpkilsFE@z>

I started just to bring a lazy-able / deduped data structure to optionAttrSetToDocTree, but now I'm also wondering if we could get rid of "loc" and "name" even.
