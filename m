From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi firmware fails to load with kernel 4.12
Date: Mon, 17 Jul 2017 13:27:05 +0000
Message-ID: <27129.c315755028@nixpkgs.nixlore.dev>
In-Reply-To: <27129@nixpkgs.nixlore.dev>
References: <27129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27129#issuecomment-315755028
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint. Backported to 17.03: https://github.com/NixOS/nixpkgs/commit/292343c5cba9c9e4917fd7854aa1389c81390f78
