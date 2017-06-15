From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: allow setting timezone via timedatectl
Date: Thu, 15 Jun 2017 19:43:49 +0000
Message-ID: <26608.c308846306@nixpkgs.nixlore.dev>
In-Reply-To: <26608@nixpkgs.nixlore.dev>
References: <26608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26608#issuecomment-308846306
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clear to me what the timezone is if you leave time.timeZone at its new default (as in this PR) and don't set the timezone with timedatectl. It'd be nice to have that answer in the option description.

+1.
