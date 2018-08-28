From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject3 introspection typelib not found
Date: Tue, 28 Aug 2018 13:24:50 +0000
Message-ID: <45662.c416582660@nixpkgs.nixlore.dev>
In-Reply-To: <45662@nixpkgs.nixlore.dev>
References: <45662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45662#issuecomment-416582660
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, trivial builder do not run `fixupPhase` so you need to run `wrapGAppsHook` manually. I updated the examples, hopefully fixing the issues.
