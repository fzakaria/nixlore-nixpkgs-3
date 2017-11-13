From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt59: darwin compatibility
Date: Mon, 13 Nov 2017 18:57:08 +0000
Message-ID: <31570.c344020749@nixpkgs.nixlore.dev>
In-Reply-To: <31570@nixpkgs.nixlore.dev>
References: <31570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31570#issuecomment-344020749
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I tend to have more trouble with `substituteInPlace` than `sed` and it seems like another way of doing the same thing, but if someone can rewrite those `sed` replacements, I'm happy to change them out. I tried copying the template suggested by the earlier `substituteInPlace` calls, but they ended up erasing the contents of the files.
