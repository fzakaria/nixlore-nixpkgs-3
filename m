From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt(creator): fix documentation build
Date: Sat, 22 Aug 2015 20:15:17 +0000
Message-ID: <9390.c133751206@nixpkgs.nixlore.dev>
In-Reply-To: <9390@nixpkgs.nixlore.dev>
References: <9390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9390#issuecomment-133751206
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Could you run this through `nox` locally, to see how many packages this would rebuild? This may not need to go into staging, especially not the Qt 5.3 changes.
