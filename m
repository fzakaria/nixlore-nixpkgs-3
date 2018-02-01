From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: set default wordlist for look
Date: Thu, 01 Feb 2018 10:09:51 +0000
Message-ID: <34486.c362219283@nixpkgs.nixlore.dev>
In-Reply-To: <34486@nixpkgs.nixlore.dev>
References: <34486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34486#issuecomment-362219283
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, when I packaged `scowl`, I wanted a good dataset for everything that uses words.txt; should there be an override or a separate output for something much smaller? `wbritish.30` is around 100K, for example, whether it has enough coverage — depends on your needs.
