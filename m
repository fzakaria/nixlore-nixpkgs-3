From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove 9
Date: Fri, 30 Mar 2018 18:57:08 +0000
Message-ID: <38136.c377596597@nixpkgs.nixlore.dev>
In-Reply-To: <38136@nixpkgs.nixlore.dev>
References: <38136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38136#issuecomment-377596597
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gah, sorry to step on your toes -- I actually got to this last night myself. See #38097 -- it also includes a removal of Java 9, 7, and I bootstrapped Java 10 with Java 10 itself, which required spinning new bootstrap binaries.
