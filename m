From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.8.26 -> 1.8.27
Date: Fri, 19 Apr 2019 07:53:37 +0000
Message-ID: <59794.c484796923@nixpkgs.nixlore.dev>
In-Reply-To: <59794@nixpkgs.nixlore.dev>
References: <59794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59794#issuecomment-484796923
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched from putting the patch in the repository to using `fetchpatch`. 
This is preferable for a number of reasons (clear patch origins, less churn, less repository growth).
