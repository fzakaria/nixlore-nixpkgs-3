From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSSL closure size increase
Date: Wed, 22 Aug 2018 11:04:00 +0000
Message-ID: <45460.c414995317@nixpkgs.nixlore.dev>
In-Reply-To: <45460@nixpkgs.nixlore.dev>
References: <45460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45460#issuecomment-414995317
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably caused by the fact that `$CC` is now set to an absolute path rather than just `gcc`.
