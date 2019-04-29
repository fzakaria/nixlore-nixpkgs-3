From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox source and extension pack download site down
Date: Mon, 29 Apr 2019 01:55:08 +0000
Message-ID: <60350.c487434831@nixpkgs.nixlore.dev>
In-Reply-To: <60350@nixpkgs.nixlore.dev>
References: <60350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60350#issuecomment-487434831
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I'm not aware of the recent treewide change from `http` URLs to `https` URLs, but in this case it really does just seem like a mistake at Oracle.

The "correct" url is https://download.virtualbox.org.  But apparently the people at Oracle renewed the SSL cert incorrectly or something.  It seems like everyone is hoping it gets fixed sometime this week.
