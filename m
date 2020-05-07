From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox fails to build on latest master if compiled with a AMD EPYC 7401P CPU
Date: Thu, 07 May 2020 15:35:24 +0000
Message-ID: <84283.c625329569@nixpkgs.nixlore.dev>
In-Reply-To: <84283@nixpkgs.nixlore.dev>
References: <84283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84283#issuecomment-625329569
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround is to build Firefox using clangStdenv.
