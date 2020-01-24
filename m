From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 1.29.6 -> 1.30.0
Date: Fri, 24 Jan 2020 15:46:44 +0000
Message-ID: <78413.c578185047@nixpkgs.nixlore.dev>
In-Reply-To: <78413@nixpkgs.nixlore.dev>
References: <78413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78413#issuecomment-578185047
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the new autoPatchelfHook abstraction (#77850) seems to select the wrong shared library (a bundled one instead of the system library):

I believe you can remove the bundled library before the patching hook runs.
And it would use the system library.
