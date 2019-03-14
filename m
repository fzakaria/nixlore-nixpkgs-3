From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt511.qtwebkit: fix on darwin
Date: Thu, 14 Mar 2019 17:37:27 +0000
Message-ID: <55983.c472980768@nixpkgs.nixlore.dev>
In-Reply-To: <55983@nixpkgs.nixlore.dev>
References: <55983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55983#issuecomment-472980768
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so `qt511.qtwebkit` is still broken on Darwin. I tested it with `qutebrowser` on release-18.09 and `phantomjs2` on master and it crashes on start. Can't debug this as I don't have a fully working lldb and macOS refuses to generate core dumps. `qt59.qtwebkit` appears to work with `phantomjs2`.
