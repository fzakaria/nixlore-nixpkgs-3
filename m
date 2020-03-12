From: "sjfloat" <sjfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Thu, 12 Mar 2020 22:21:52 +0000
Message-ID: <82291.c598458259@nixpkgs.nixlore.dev>
In-Reply-To: <82291@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#issuecomment-598458259
X-GitHub-Login: sjfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, Qt5 is going to take some puzzling out. I managed to build something, but I got runtime errors due, I assume, to needing `wrapQtAppsHook`. It's not clear to me yet how to go about that.
