From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-builder: 3.30.2 -> 3.30.3
Date: Thu, 17 Jan 2019 21:19:45 +0000
Message-ID: <54205.r193846206@nixpkgs.nixlore.dev>
In-Reply-To: <54205@nixpkgs.nixlore.dev>
References: <54205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54205#pullrequestreview-193846206
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Runs OK when all the sdks and dependencies are built (tested with the polari project). There's warnings, and there was a crash when all sdks was finished downloading, but I don't think those are regressions.

Reviewed-by: hedning <hedning@users.noreply.github.com>
