From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] /run/mysqld now 0755 (instead 0700)
Date: Sun, 26 Apr 2015 13:06:54 +0000
Message-ID: <7482.c96377082@nixpkgs.nixlore.dev>
In-Reply-To: <7482@nixpkgs.nixlore.dev>
References: <7482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7482#issuecomment-96377082
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't think much about it - just tried to be most secure. So I guess for socket connections 755 is probably better and eventually that even solves the "connect to localhost" issue I found.
