From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qutebrowser: fix youtube segfaults and certificate problems
Date: Sat, 16 Jan 2016 07:53:31 +0000
Message-ID: <12414.c172170444@nixpkgs.nixlore.dev>
In-Reply-To: <12414@nixpkgs.nixlore.dev>
References: <12414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12414#issuecomment-172170444
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I missed that.  I have downgraded libsoup and glib-networking to the latest stable releases, and verified that they still fix the bug.
