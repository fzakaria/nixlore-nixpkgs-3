From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: remove local-fs.target, which was accidentially added to systemd 243
Date: Mon, 23 Sep 2019 10:52:28 +0000
Message-ID: <69253.c534049440@nixpkgs.nixlore.dev>
In-Reply-To: <69253@nixpkgs.nixlore.dev>
References: <69253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69253#issuecomment-534049440
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough. However I think it's still a noble goal to be as "upstream as possible" and talking to the systemd developers gave me a lot of confidence that we can get rid of many of the patches that we currently have.   But that doesn't mean those patches have to live in nixpkgs as a list of patches  of course. Those are two orthogonal things.  Our fork will also be easier to manage even if we keep it in version control but the amount of patches is smaller.

 However, in the event that we're able to reduce that patch count to a single patch or two, I think having the patch in nixpkgs instead is desirable. However that is all future work. Step one would be reducing the patch count, which will improve the situation either way.
