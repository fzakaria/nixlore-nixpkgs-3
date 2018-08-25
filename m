From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Sat, 25 Aug 2018 14:37:02 +0000
Message-ID: <44994.c415973521@nixpkgs.nixlore.dev>
In-Reply-To: <44994@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#issuecomment-415973521
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin did you get it to work with mysql or postgresql database?

I do get `SQLSTATE[HY000] [2002] No such file or directory`, when configuring mysql, suggesting php is unable to find the socket file.

Also didn't test caching, webfinger and file uploads.
