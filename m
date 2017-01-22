From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] DNS related changes
Date: Sun, 22 Jan 2017 21:26:10 +0000
Message-ID: <21999.c274360961@nixpkgs.nixlore.dev>
In-Reply-To: <21999@nixpkgs.nixlore.dev>
References: <21999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21999#issuecomment-274360961
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj usually distincts packages updates are splitted in multiple PR.

You PR mix package creation with package update and refactoring.

IMHO, your changeset could be merged faster splitted in 4 PR (dnschain, power dns, namecoind, dnscrypt)
