From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate explicit setting of `phases = [...]`
Date: Fri, 06 Aug 2021 03:30:15 +0000
Message-ID: <28910.c893974774@nixpkgs.nixlore.dev>
In-Reply-To: <28910@nixpkgs.nixlore.dev>
References: <28910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28910#issuecomment-893974774
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should either undocument phases

Nope.

First, many automated packages use it as a low-level structure. If they are still present, then they should stay documented even if they are not recommended for high-level human-generated packages.

Second, undocument things is an horrendous practice. An undocumented piece in a code makes it harder to understand, and it can become frustrating for a newcomer.

> or at least write that it's a bad idea

It is the best course of action indeed.
