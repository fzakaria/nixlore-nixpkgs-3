From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make default config an argument default instead of using null check
Date: Wed, 22 Jun 2016 22:15:06 +0000
Message-ID: <16416.c227894119@nixpkgs.nixlore.dev>
In-Reply-To: <16416@nixpkgs.nixlore.dev>
References: <16416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16416#issuecomment-227894119
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer to keep simple expressions as default arguments. Otherwise it makes it hard to follow what's going on before even entering the function.
