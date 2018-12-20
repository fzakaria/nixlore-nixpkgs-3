From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdfmod module
Date: Thu, 20 Dec 2018 07:59:14 +0000
Message-ID: <52484.c448907102@nixpkgs.nixlore.dev>
In-Reply-To: <52484@nixpkgs.nixlore.dev>
References: <52484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52484#issuecomment-448907102
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I suggest that we neither create a dummy NixOS module, nor drop the package from nixpkgs?

At the moment, the package produces a runtime error when GConf is missing. That's not ideal but probably better than the two choices above.
