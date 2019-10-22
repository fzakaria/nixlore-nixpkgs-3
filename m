From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texmaker: use wrapQtAppsHook
Date: Tue, 22 Oct 2019 15:08:40 +0000
Message-ID: <71675.c545009175@nixpkgs.nixlore.dev>
In-Reply-To: <71675@nixpkgs.nixlore.dev>
References: <71675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71675#issuecomment-545009175
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure this is related since this is the error: `<command-line>: error: missing terminating " character` but I can confirm that this PR fixes the build on 19.09.

The problem was introduced with merging staging-next into master. Let's merge this one first and then wait for the Qt problems to straighten out on master.
