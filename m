From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undeclared identifier '__inline_isnanl' on Darwin
Date: Fri, 25 Jan 2019 21:24:34 +0000
Message-ID: <54586.c457734213@nixpkgs.nixlore.dev>
In-Reply-To: <54586@nixpkgs.nixlore.dev>
References: <54586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54586#issuecomment-457734213
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using just isnan was my proposed solution in https://github.com/ldc-developers/ldc/issues/2982#issuecomment-457694068.
I thought it's an issue with nixpkgs but as your explanation goes it makes now more sense to me to fix it upstream.
Let's see what the LDC folks say about my proposed solution.
