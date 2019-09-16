From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Don't use deprecated dbusdirs
Date: Mon, 16 Sep 2019 16:22:49 +0000
Message-ID: <68875.c531851669@nixpkgs.nixlore.dev>
In-Reply-To: <68875@nixpkgs.nixlore.dev>
References: <68875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68875#issuecomment-531851669
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, that is good. But I do not see much benefit in applying them here.

I'd disagree. The added value is that the dbus sys directory is now correct, and that's what this PR is for. The patches are the means to this. If I wasn't going to do that I wouldn't have opened this PR.
