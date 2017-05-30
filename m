From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Valgrind's memcheck reporting many false positives
Date: Tue, 30 May 2017 22:47:48 +0000
Message-ID: <25917.c305030518@nixpkgs.nixlore.dev>
In-Reply-To: <25917@nixpkgs.nixlore.dev>
References: <25917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25917#issuecomment-305030518
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the looks of it mesa needs support for it too. 6e26510cfe7d52de405334584a9bc1af7ab65332 should do the trick, I think.
