From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TOR service directory permissions
Date: Sat, 08 Sep 2018 16:13:10 +0000
Message-ID: <46271.c419654528@nixpkgs.nixlore.dev>
In-Reply-To: <46271@nixpkgs.nixlore.dev>
References: <46271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46271#issuecomment-419654528
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about that.
To get access to (default) `/var/lib/tor`, we can set `CacheDirectoryGroupReadable` to 1.
Thank you so much!
