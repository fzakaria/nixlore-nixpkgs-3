From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/undervolt: correct description of numerical input
Date: Tue, 04 Jun 2019 18:52:30 +0000
Message-ID: <62659.c498797384@nixpkgs.nixlore.dev>
In-Reply-To: <62659@nixpkgs.nixlore.dev>
References: <62659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62659#issuecomment-498797384
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could change the type to `types.strMatching "-[0-9]+"` instead of `types.str`. Like @joachifm it seems that an integer type would be nicest but I guess string may have to do for backwards compatibility reasons?
