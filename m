From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcatcher: 0.6.5 -> 0.7.1
Date: Thu, 28 Mar 2019 10:34:14 +0000
Message-ID: <56575.c477539131@nixpkgs.nixlore.dev>
In-Reply-To: <56575@nixpkgs.nixlore.dev>
References: <56575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56575#issuecomment-477539131
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'd like to avoid having GCC in the mailcatcher closure but I think it happens at a lower level (e.g. in the bundlerApp code) and thus it might be good for another PR/issue
