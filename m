From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 0.91 -> 1.0
Date: Sun, 08 Jul 2018 02:07:44 +0000
Message-ID: <43159.r135219910@nixpkgs.nixlore.dev>
In-Reply-To: <43159@nixpkgs.nixlore.dev>
References: <43159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43159#pullrequestreview-135219910
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Maybe a normal cp & chmod +w would be better, which would indicate that it actually needs write permissions, instead of "abusing" the --no-preserve of cp. Ultimately it doesn't matter much though ;)

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
