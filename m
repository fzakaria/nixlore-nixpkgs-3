From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant module overrides `extraComponents` when `autoExtraComponents` is true
Date: Fri, 20 Jul 2018 11:15:15 +0000
Message-ID: <43843.c406570957@nixpkgs.nixlore.dev>
In-Reply-To: <43843@nixpkgs.nixlore.dev>
References: <43843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43843#issuecomment-406570957
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu Sorry for that. That's definitely not intended. In #43845, I changed it so that `extraComponents` is only overridden if `config != null`.
