From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: C.UTF-8 locales
Date: Mon, 29 Jul 2019 10:37:10 +0000
Message-ID: <54485.c515939892@nixpkgs.nixlore.dev>
In-Reply-To: <54485@nixpkgs.nixlore.dev>
References: <54485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54485#issuecomment-515939892
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Throwing such an exception seems a correct way to handle unusable `$LANG`.  Well, the message printed to user might be a bit more friendly :-)
