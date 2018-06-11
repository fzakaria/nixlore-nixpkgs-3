From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg-config is unable to find packages even though installed
Date: Mon, 11 Jun 2018 10:28:58 +0000
Message-ID: <41825.c396197584@nixpkgs.nixlore.dev>
In-Reply-To: <41825@nixpkgs.nixlore.dev>
References: <41825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41825#issuecomment-396197584
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was the problem, I had no idea about this. Thanks.
Fixes #39955 properly.
