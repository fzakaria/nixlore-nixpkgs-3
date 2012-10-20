From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mostly blank screen after x-updates merge.
Date: Sat, 20 Oct 2012 22:40:57 +0000
Message-ID: <163.c9637641@nixpkgs.nixlore.dev>
In-Reply-To: <163@nixpkgs.nixlore.dev>
References: <163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163#issuecomment-9637641
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 2fed9df, "Some X.org updates (include xorg-server to 1.12.4)", is the culprit: I can see the login screen with the previous commit, and get the blank-with-noise screen with 2fed9df.  I am not sure what to do next.
