From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How does fetchpatch handle exludes?
Date: Sat, 09 Dec 2017 12:46:14 +0000
Message-ID: <32504.c350459588@nixpkgs.nixlore.dev>
In-Reply-To: <32504@nixpkgs.nixlore.dev>
References: <32504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32504#issuecomment-350459588
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to change the hash manually after adding `excludes` currently to invalidate the old one currently..
