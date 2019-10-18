From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome session randomly crashes on unlock
Date: Fri, 18 Oct 2019 10:31:34 +0000
Message-ID: <71305.c543661046@nixpkgs.nixlore.dev>
In-Reply-To: <71305@nixpkgs.nixlore.dev>
References: <71305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71305#issuecomment-543661046
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that irks me is that when session crashes, we get many secondary crashes as well due to projects not handling session disappearing gracefully. I always mean to report that upstream but never get to it.

I don't know what pasystray is, but could you try rebuilding it with debugging symbols and sharing a backtrack?
