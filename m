From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: add ${git} to the $PATH of the wrapper
Date: Fri, 27 May 2016 15:21:10 +0000
Message-ID: <15691.c222175125@nixpkgs.nixlore.dev>
In-Reply-To: <15691@nixpkgs.nixlore.dev>
References: <15691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15691#issuecomment-222175125
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it feasible to patch this into the source instead of adding to the wrapper? It makes no practical difference but is a cleaner solution (IMO).
