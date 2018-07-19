From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.simpleldap: remove
Date: Thu, 19 Jul 2018 07:35:49 +0000
Message-ID: <43782.c406183686@nixpkgs.nixlore.dev>
In-Reply-To: <43782@nixpkgs.nixlore.dev>
References: <43782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43782#issuecomment-406183686
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging from https://github.com/gdub/python-simpleldap/blob/0.8/setup.py#L12-L14, we should set `disabled = isPy3k`.
