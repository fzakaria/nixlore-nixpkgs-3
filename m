From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive classico package missing
Date: Mon, 02 Jan 2017 07:32:17 +0000
Message-ID: <21577.c269940862@nixpkgs.nixlore.dev>
In-Reply-To: <21577@nixpkgs.nixlore.dev>
References: <21577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21577#issuecomment-269940862
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not all packages on CTAN are part of texlive. We had a similar question here: https://github.com/NixOS/nixpkgs/issues/21334

If you want to create your own package living outside of texlive, you can adapt the following package: 
https://github.com/NixOS/nixpkgs/issues/17748#issuecomment-242558135
