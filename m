From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: allow sending mail when using opensmtpd
Date: Thu, 29 Mar 2018 20:25:09 +0000
Message-ID: <38067.c377361388@nixpkgs.nixlore.dev>
In-Reply-To: <38067@nixpkgs.nixlore.dev>
References: <38067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38067#issuecomment-377361388
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If no absolulte path is needed, simple $PATH lookup could suffice, with priority ordering by directory position in the $PATH list. Does mdadm need absolute path?

Please add full explanation in the commit message, not just the PR message. The PR message starts out with the contents of the commit message, so the text only needs to be written once (not even copy-pasted).
