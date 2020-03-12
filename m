From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 79: mailutils-3.2: 1 advisory
Date: Thu, 12 Mar 2020 20:37:32 +0000
Message-ID: <76005.c598407374@nixpkgs.nixlore.dev>
In-Reply-To: <76005@nixpkgs.nixlore.dev>
References: <76005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76005#issuecomment-598407374
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires `maidag` executable to be setuid which isn't our case, I think NixOS is not affected.
