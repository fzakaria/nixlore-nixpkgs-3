From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update IPython to 3.1.0
Date: Sat, 02 May 2015 20:07:20 +0000
Message-ID: <7380.c98394983@nixpkgs.nixlore.dev>
In-Reply-To: <7380@nixpkgs.nixlore.dev>
References: <7380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7380#issuecomment-98394983
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar AFAICT the hash change from httpretty revealed that it was missing the certifi dependency. I took the liberty of splitting the commits as per @bjornfor request and commit them in ebe3802a8f117989251f1af32ad0397e9c236c60 a5b17ecc945eda6e7248ff7cf2bd17430f003e9a c9f7c574eca907070066b75a459688433b587fb1
