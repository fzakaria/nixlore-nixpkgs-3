From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.salmon-mail: 3.1.1 -> 3.2.0
Date: Wed, 01 Apr 2020 17:26:41 +0000
Message-ID: <82166.c607385037@nixpkgs.nixlore.dev>
In-Reply-To: <82166@nixpkgs.nixlore.dev>
References: <82166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82166#issuecomment-607385037
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer If I understand correctly, OfBorg builds fine for Linux, also it builds fine on my machine and also @bhipple machine. I'd need to be able to reproduce the failure in order to fix it. Could you share the command you used to build which resulted in the failure? But if it builds fine on OfBorg, isn't that then ok?

Apparently, Darwin is still failing, so I guess I should either disable tests for Darwin or disable the whole package for Darwin. Any suggestions?
