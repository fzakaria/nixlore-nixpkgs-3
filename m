From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS module system: improve one of error messages
Date: Wed, 05 Jun 2019 03:34:56 +0000
Message-ID: <62712.c498926293@nixpkgs.nixlore.dev>
In-Reply-To: <62712@nixpkgs.nixlore.dev>
References: <62712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62712#issuecomment-498926293
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's cool ! I have many similar issues where it can't pinpoint the issue.  I just need to add `_file = "module at ${__curPos.file}:${toString __curPos.line}";` good to know.
