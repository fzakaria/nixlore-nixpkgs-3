From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Move databases from /var/db to /var/lib for 17.09
Date: Wed, 31 May 2017 12:05:34 +0000
Message-ID: <26256.c305170318@nixpkgs.nixlore.dev>
In-Reply-To: <26256@nixpkgs.nixlore.dev>
References: <26256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26256#issuecomment-305170318
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about we create a compatibility symlink `/var/lib/mysql -> /var/db/mysql`?
