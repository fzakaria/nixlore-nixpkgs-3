From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: re-enable demos
Date: Fri, 14 Jun 2019 12:45:11 +0000
Message-ID: <63060.c502095508@nixpkgs.nixlore.dev>
In-Reply-To: <63060@nixpkgs.nixlore.dev>
References: <63060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63060#issuecomment-502095508
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, my take is that it is useful to have them compiled. It may no be the best way but unless someone wants to work on separate outputs and refactoring wrapGAppsHook, I suggest we merge this as-is, and see later if someone really needs this to work in the improved way. I am not going to adapt to all the suggestions here but we can close this PR and open a proper issue if it seems better suited.
