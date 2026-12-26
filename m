From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: 1.180.0 -> 1.190.0
Date: Sat, 26 Dec 2026 19:37:03 +0000
Message-ID: <607363.c8101558111@nixpkgs.nixlore.dev>
In-Reply-To: <607363@nixpkgs.nixlore.dev>
References: <607363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607363#issuecomment-8101558111
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just hopping in here to make a note that at least on my system semgrep is broken on current nixpkgs due to the recent python updates and this seems to extend to downstream consumers of semgrep as well. idk if it's worthwhile to split that out into a dedicated hotfix in the meantime or if it's preferable to just wait until this version update is out.
