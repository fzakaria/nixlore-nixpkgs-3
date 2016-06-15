From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python wheel package is "empty"
Date: Wed, 15 Jun 2016 10:00:57 +0000
Message-ID: <16243.c226143010@nixpkgs.nixlore.dev>
In-Reply-To: <16243@nixpkgs.nixlore.dev>
References: <16243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16243#issuecomment-226143010
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because wheel package is installed using bootstrapped-pip, which already contains wheel package so it will skip the installation.
