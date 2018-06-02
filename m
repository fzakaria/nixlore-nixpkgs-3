From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-import: fix environment bugs
Date: Sat, 02 Jun 2018 00:17:00 +0000
Message-ID: <41371.c394040594@nixpkgs.nixlore.dev>
In-Reply-To: <41371@nixpkgs.nixlore.dev>
References: <41371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41371#issuecomment-394040594
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only fixes one of the issues, now there is a different problem related to `PASSWORD_STORE_BIN` being set to `$0`, because it assumes that it is being invoked as `/path/to/pass import`.
