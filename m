From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbladeRF: 1.4.0 -> 1.9.0
Date: Sun, 07 Jan 2018 21:28:21 +0000
Message-ID: <33551.c355854128@nixpkgs.nixlore.dev>
In-Reply-To: <33551@nixpkgs.nixlore.dev>
References: <33551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33551#issuecomment-355854128
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems hard to fix and test without a mac. I suggest reverting the last commit and go with linux platform only. The old version was linux only too.
