From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: 67.0.1 -> 67.0.2
Date: Wed, 12 Jun 2019 08:40:11 +0000
Message-ID: <63016.c501177152@nixpkgs.nixlore.dev>
In-Reply-To: <63016@nixpkgs.nixlore.dev>
References: <63016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63016#issuecomment-501177152
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is an upstream issue: https://bugzilla.mozilla.org/show_bug.cgi?id=1500436

Try building with at most 10 cores. Sometimes I have to go as low as 4. It really seems like a timing issues with some concurrent jobs.

The workaround mentioned in the bugzilla report (adding `-v`) didn't work for me when I tried.
