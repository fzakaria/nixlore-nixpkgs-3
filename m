From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: unzip-6.0: 1 advisory
Date: Wed, 02 Oct 2019 09:14:56 +0000
Message-ID: <70129.c537408691@nixpkgs.nixlore.dev>
In-Reply-To: <70129@nixpkgs.nixlore.dev>
References: <70129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70129#issuecomment-537408691
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We tried fixing that one in the past and the fix had to be rolled back due to an incomplete patch. By now hopefully the situation is clearer and someone can give it another attempt.

Initial fix attempt: https://github.com/NixOS/nixpkgs/pull/64909
Rollback (w/ a few test cases that broke): https://github.com/NixOS/nixpkgs/pull/65393
