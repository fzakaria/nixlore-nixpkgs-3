From: "christopher-l" <christopher-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update spotify to 1.0.19.106
Date: Thu, 14 Jan 2016 23:30:29 +0000
Message-ID: <12191.c171816355@nixpkgs.nixlore.dev>
In-Reply-To: <12191@nixpkgs.nixlore.dev>
References: <12191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12191#issuecomment-171816355
X-GitHub-Login: christopher-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `zenity` with `propagatedUserEnvPkgs`.

For some reason, spotify segfaults on my system at the moment right after starting it, but it does this for the old version as well, so it is probably unrelated to this update.

Update: It was because of my `GTK2_RC_FILES` environment variable. Never mind.
