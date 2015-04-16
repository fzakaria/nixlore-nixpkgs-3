From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: update from 8.4pl5 to 8.4pl6
Date: Thu, 16 Apr 2015 06:50:21 +0000
Message-ID: <7390.c93658678@nixpkgs.nixlore.dev>
In-Reply-To: <7390@nixpkgs.nixlore.dev>
References: <7390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7390#issuecomment-93658678
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the Travis build log, we can see that some process get « Killed ». I don’t know why (maybe an out-of-memory?). The `coq` package only gets built correctly.

I have not tested everything locally, but since this update is a bugfix release, I think it should be fine.
