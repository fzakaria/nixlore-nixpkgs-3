From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: 2.0.49 -> 2.0.51
Date: Tue, 22 Oct 2019 18:14:29 +0000
Message-ID: <71700.c545087892@nixpkgs.nixlore.dev>
In-Reply-To: <71700@nixpkgs.nixlore.dev>
References: <71700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71700#issuecomment-545087892
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The munin service in NixOS is currently broken due to bug in perl-5.30: https://github.com/NixOS/nixpkgs/issues/70930. Waiting for perl bugfix to be released. (This PR can still be merged, of course, but it'll be more difficult to test.)
