From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to RedShift service
Date: Thu, 13 Feb 2014 16:54:17 +0000
Message-ID: <1739.c34999161@nixpkgs.nixlore.dev>
In-Reply-To: <1739@nixpkgs.nixlore.dev>
References: <1739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1739#issuecomment-34999161
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also noticed that we have no `wantedBy` for this service, so just enabling it is fairly useless as nothing starts it. Should we make this to start with `display-manager` or something?
