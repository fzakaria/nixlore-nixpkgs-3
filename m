From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: allow weston to build against unstable with --enable-rdp-compositor
Date: Tue, 13 Sep 2016 13:16:15 +0000
Message-ID: <18556.c246677318@nixpkgs.nixlore.dev>
In-Reply-To: <18556@nixpkgs.nixlore.dev>
References: <18556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18556#issuecomment-246677318
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

freerdp was bumped at https://github.com/NixOS/nixpkgs/commit/54900180343eee7b87b4186f1179a568460514da without explanation of why the 2.0 pre-release is needed. @peterhoeg and others have proposed bumps to not-so-bleeding edge versions before but it kind of stopped with the weston build problem. I don't use or really care about any of this so whatever works ... if it can be fixed that sounds great.

EDIT: the bump was actually explained, for some reason only the commit not the PR or merge object appeared in my github history feed ...
