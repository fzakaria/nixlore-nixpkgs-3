From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postfix: 3.2.3 -> 3.2.5 and correct license
Date: Thu, 01 Feb 2018 01:45:24 +0000
Message-ID: <34479.c362131180@nixpkgs.nixlore.dev>
In-Reply-To: <34479@nixpkgs.nixlore.dev>
References: <34479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34479#issuecomment-362131180
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

let's run the dovecot test since that uses postfix and that as as close as we can get to verify a working postfix without doing it manually.
@GrahamcOfBorg test dovecot
