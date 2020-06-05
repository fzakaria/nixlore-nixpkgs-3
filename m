From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support generating DSA-like DH parameters
Date: Fri, 05 Jun 2020 06:52:28 +0000
Message-ID: <51617.c639294210@nixpkgs.nixlore.dev>
In-Reply-To: <51617@nixpkgs.nixlore.dev>
References: <51617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51617#issuecomment-639294210
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://www.openssl.org/news/secadv/20160128.txt this option should be only used for certain ciphers as the name suggests and is not safe in general.
