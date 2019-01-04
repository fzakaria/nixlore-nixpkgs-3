From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: assert whether `name` or (`pname` and `version`) are given
Date: Fri, 04 Jan 2019 16:20:25 +0000
Message-ID: <53327.c451491139@nixpkgs.nixlore.dev>
In-Reply-To: <53327@nixpkgs.nixlore.dev>
References: <53327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53327#issuecomment-451491139
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we use `lib.assertMsg`?
