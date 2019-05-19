From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxisd: 1.2.0 -> 1.4.3
Date: Sun, 19 May 2019 01:17:51 +0000
Message-ID: <59401.c493718830@nixpkgs.nixlore.dev>
In-Reply-To: <59401@nixpkgs.nixlore.dev>
References: <59401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59401#issuecomment-493718830
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mguentner can you briefly explain why the code in `preStart` is no longer required? It looks like you're moving from a mutable config file to immutable so are there any backward compatibility/upgrade issues to consider?
