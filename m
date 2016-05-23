From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: add version 4.2
Date: Mon, 23 May 2016 06:40:37 +0000
Message-ID: <15637.c220898636@nixpkgs.nixlore.dev>
In-Reply-To: <15637@nixpkgs.nixlore.dev>
References: <15637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15637#issuecomment-220898636
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't merge (even to staging) before it's build tested. One can also do this in two steps; add 4.2 and _later_ switch the default to 4.2 (this PR does both in commit).
