From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: 2019-11-14 -> 2020-03-27
Date: Sun, 29 Mar 2020 23:25:06 +0000
Message-ID: <80875.c605718170@nixpkgs.nixlore.dev>
In-Reply-To: <80875@nixpkgs.nixlore.dev>
References: <80875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80875#issuecomment-605718170
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, wheels are `.zip` files and dependent on filesystem traversal :expressionless:  Hopefully this fixes it:

@GrahamcOfBorg test gvisor
