From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmind: fix mimeType, xscheme-handler -> x-scheme-handler
Date: Thu, 22 Aug 2019 20:01:01 +0000
Message-ID: <67288.c524055368@nixpkgs.nixlore.dev>
In-Reply-To: <67288@nixpkgs.nixlore.dev>
References: <67288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67288#issuecomment-524055368
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely update-mime-database? Maybe we should have some NixOS tests that can tell us about these errors. update-desktop-database
