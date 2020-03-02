From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: Set TCP_CONG_CUBIC=yes to restore the default
Date: Mon, 02 Mar 2020 17:02:53 +0000
Message-ID: <81500.c593506921@nixpkgs.nixlore.dev>
In-Reply-To: <81500@nixpkgs.nixlore.dev>
References: <81500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81500#issuecomment-593506921
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you want to set `DEFAULT_CUBIC` instead since we dont care if it is builtin or module.
