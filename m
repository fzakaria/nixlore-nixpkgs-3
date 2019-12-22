From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add rubyMinimal
Date: Sun, 22 Dec 2019 13:46:58 +0000
Message-ID: <75566.c568263714@nixpkgs.nixlore.dev>
In-Reply-To: <75566@nixpkgs.nixlore.dev>
References: <75566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75566#issuecomment-568263714
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> I think ever user of rubyMinimal will have at least one other package
>> that uses OpenSSL anyway.
>
> That doesn’t necessarily hold on restricted systems or on CI systems
> which get redeployed on every run.

Do the machines you want to use this on otherwise have OpenSSL
installed?
