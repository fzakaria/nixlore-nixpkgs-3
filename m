From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kerberos in openssh
Date: Sat, 15 Jun 2013 10:25:27 +0000
Message-ID: <627.c19494387@nixpkgs.nixlore.dev>
In-Reply-To: <627@nixpkgs.nixlore.dev>
References: <627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/627#issuecomment-19494387
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not particularly fond of the `mkOpenssh` function,  because its purpose is redundant to the `overrides` mechanism that we have in Nixpkgs already.

Also, the `name` logic inside of the OpenSSL expression seems to duplicate what `appendToName` function does.
