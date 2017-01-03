From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build haskell package 'mysql' on 16.09 (16.09.741.354fd37)
Date: Tue, 03 Jan 2017 18:45:37 +0000
Message-ID: <19593.c270190266@nixpkgs.nixlore.dev>
In-Reply-To: <19593@nixpkgs.nixlore.dev>
References: <19593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19593#issuecomment-270190266
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, we should disable check phase as it depends on networking and enable this package again.
