From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmilter: Fix a couple of bugs
Date: Tue, 24 Jan 2017 17:49:09 +0000
Message-ID: <21866.c274880972@nixpkgs.nixlore.dev>
In-Reply-To: <21866@nixpkgs.nixlore.dev>
References: <21866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21866#issuecomment-274880972
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Maybe we should hold off on this PR until @avnik can change the interface for configuring the listening socket.  Changing the interface is going to be better than what I'm doing here.

Also, @avnik, if you come up with something let me know and I can test it.
