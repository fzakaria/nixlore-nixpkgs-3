From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 3.4.6 -> 3.4.8 (backport)
Date: Fri, 01 Feb 2019 04:49:34 +0000
Message-ID: <55022.c459605261@nixpkgs.nixlore.dev>
In-Reply-To: <55022@nixpkgs.nixlore.dev>
References: <55022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55022#issuecomment-459605261
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog backport as requested. Tests run fine on my machine. The aarch64 seems to be related to darcs again it looks like. This means that redmine is probably already broken on aarch64 in 18.09 I would imagine. The solution is to get whatever dependency of darcs that is broken fixed, or failing that simply disable darcs support on platforms for which it's broken.

Either way unrelated to this PR in my opinion.

Let me know what you think.

Thanks!
