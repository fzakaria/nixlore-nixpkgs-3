From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unclutter-xfixes.service: wantedBy default.target:
Date: Sun, 19 Mar 2017 19:08:13 +0000
Message-ID: <23841.c287639122@nixpkgs.nixlore.dev>
In-Reply-To: <23841@nixpkgs.nixlore.dev>
References: <23841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23841#issuecomment-287639122
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing. While unclutter is broken as-is, I think this PR fails to address the underlying issues while introducing new problems (inappropriately starting for all logins, without any guarantee that preconditions will be satisfied when unit is activated).
