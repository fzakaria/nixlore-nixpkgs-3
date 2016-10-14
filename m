From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Fri, 14 Oct 2016 21:19:32 +0000
Message-ID: <18380.c253922176@nixpkgs.nixlore.dev>
In-Reply-To: <18380@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#issuecomment-253922176
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm me? I'm not very familiar with the inner workings of the module system. From a general PL perspective, I'd consider making extensibililty opt-in--i.e. have `closedEnum` and `openEnum`--but I haven't thought about the specifics of the nixpkgs usecase.

Also, while I'm in general happy to review things note I don't have push access.
