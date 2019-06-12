From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp: init at 2019.06.11
Date: Wed, 12 Jun 2019 01:57:17 +0000
Message-ID: <62978.c501090117@nixpkgs.nixlore.dev>
In-Reply-To: <62978@nixpkgs.nixlore.dev>
References: <62978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62978#issuecomment-501090117
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT it should be rather platform-independent. It's just a regular Rust app...
There are several other Rust application packages that don't have ``platforms`` and I'm not sure if they should.
