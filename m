From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photivo: fix build with lensfun >= 0.3
Date: Sun, 05 Mar 2017 23:42:15 +0000
Message-ID: <23499.c284273521@nixpkgs.nixlore.dev>
In-Reply-To: <23499@nixpkgs.nixlore.dev>
References: <23499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23499#issuecomment-284273521
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, isn't that interesting… Seems like git will change the line ending unless you have a global configuration set or use a [gitattributes](https://www.git-scm.com/docs/gitattributes) file. I'm reluctant to add a gitattributes file just for this file.

So I'm inclined to just use the forum source. It's been a stable link for like two years so hopefully it will stick around for longer. Alternatively, can use https://github.com/driesz/photivo/ as upstream, it seems to include this fix and some other stuff. Don't know how official it is, though.
