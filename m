From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [17.09] dovecot mailbox quoteing
Date: Fri, 09 Feb 2018 12:30:56 +0000
Message-ID: <34760.c364421322@nixpkgs.nixlore.dev>
In-Reply-To: <34760@nixpkgs.nixlore.dev>
References: <34760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34760#issuecomment-364421322
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`escapedNixString` is required here: https://github.com/NixOS/nixpkgs/pull/34760/files#diff-4ef33a7568e82d463e872a450a6c2b7cR125

While we could technically change that this makes more sense and is in line with master.
