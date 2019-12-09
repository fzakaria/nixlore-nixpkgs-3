From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Mon, 09 Dec 2019 11:02:01 +0000
Message-ID: <63489.c563183471@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-563183471
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This probably doesn't help you very much, but I'd like to point out that baloo has gotten a lot better than it was in the past and the only cases where where it has run wild recently has been because it just did what it was supposed to - index files.

Good, to know that it has improved but i have to disagree with you. For me it re-indexed the same two files over and over again in an endless loop taking my whole system into an out of memory state after a few hours. It was a normal file on my btrfs. I don't use any kind of network sync. I'm quite sure that there was no process running changing anything in those files. And even if it did, baloo should not 'memory leak'. So it is definitely buggy. I commented my problem on some exiting bug report which seemed similar to mine: See here: https://bugs.kde.org/show_bug.cgi?id=413694
