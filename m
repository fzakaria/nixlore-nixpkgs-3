From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Thu, 22 Jun 2017 01:15:17 +0000
Message-ID: <26668.c310248159@nixpkgs.nixlore.dev>
In-Reply-To: <26668@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#issuecomment-310248159
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurrriq I thought this would prevent the need for override? I thought that this change allowed you to install `beam.packages.erlangR19.lfe` to have it build on R19.
