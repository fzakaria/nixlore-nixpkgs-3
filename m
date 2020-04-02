From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: 1.1.1d -> 1.1.1e
Date: Thu, 02 Apr 2020 07:51:31 +0000
Message-ID: <82789.c607681726@nixpkgs.nixlore.dev>
In-Reply-To: <82789@nixpkgs.nixlore.dev>
References: <82789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82789#issuecomment-607681726
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To recap: pyopenssl fails to build with that, upstream tracking issue is in https://github.com/pyca/pyopenssl/issues/899.

I'll file PRs applying just the CVE-fixing patch. We can probably still "properly" bump `openssl` as soon as `pyopenssl` has updated their code.
