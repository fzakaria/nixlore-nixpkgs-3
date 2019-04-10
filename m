From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluentd: 1.2.3 -> 1.4.2
Date: Wed, 10 Apr 2019 10:26:49 +0000
Message-ID: <59234.c481634215@nixpkgs.nixlore.dev>
In-Reply-To: <59234@nixpkgs.nixlore.dev>
References: <59234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59234#issuecomment-481634215
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realise I should also make the override conditional on the version of `thrift` because I believe this has been fixed. So I'll add an extra `&& lib.versionAtLeast attrs.version "<version with a fix>"` condition...
