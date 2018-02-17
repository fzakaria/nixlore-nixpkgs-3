From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morty: init -> 0.2.0
Date: Sat, 17 Feb 2018 12:35:45 +0000
Message-ID: <34886.c366438594@nixpkgs.nixlore.dev>
In-Reply-To: <34886@nixpkgs.nixlore.dev>
References: <34886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34886#issuecomment-366438594
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the fixed uid/gid mapping, under the assumption that a proxy has little worthwhile state.
