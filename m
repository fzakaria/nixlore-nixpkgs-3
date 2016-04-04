From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running tinc via systemd does not seem to able to use dns
Date: Mon, 04 Apr 2016 14:35:55 +0000
Message-ID: <14433.c205324790@nixpkgs.nixlore.dev>
In-Reply-To: <14433@nixpkgs.nixlore.dev>
References: <14433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14433#issuecomment-205324790
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I can't reproduce this here. Name resolution works for me within tinc. Also using tinc_pre in the same version.

Have you checked that name resolution works in general on that host?
