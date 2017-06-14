From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: fix closure size on OSX
Date: Wed, 14 Jun 2017 17:34:56 +0000
Message-ID: <26550.c308503925@nixpkgs.nixlore.dev>
In-Reply-To: <26550@nixpkgs.nixlore.dev>
References: <26550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26550#issuecomment-308503925
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the latest commit enables -dead-strip for justStaticExecutables, which shrinks the closure for purescript, and also shrinks the main output for things like hlint from 30mb to 19mb and pandoc from 129mb to 106mb
