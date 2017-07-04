From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Tue, 04 Jul 2017 07:47:54 +0000
Message-ID: <27105.c312805987@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-312805987
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, it occurred to me that you're probably talking about names other than localhost ...

EDIT: but then it seems like we're trying to support odd use cases; who would try to map a name to localhost *and* some other address in the same hosts file configuration? That just seems confused.
