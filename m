From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: use python3
Date: Tue, 10 Mar 2020 23:19:42 +0000
Message-ID: <71742.c597366627@nixpkgs.nixlore.dev>
In-Reply-To: <71742@nixpkgs.nixlore.dev>
References: <71742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71742#issuecomment-597366627
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's a big one. This is already work-in-progress in https://github.com/NixOS/nixpkgs/pull/70474. Help is welcome of course, especially if you want to look into the sphinx issue. I'm thinking about just disabling the docbuild for now, but even if I do that there still might be other problems (see the mailing list thread linked in #70474) and it would be nice to keep the docs.
