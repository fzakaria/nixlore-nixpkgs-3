From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove uses of gzip that might capture build time
Date: Tue, 20 Dec 2016 14:47:45 +0000
Message-ID: <21306.c268261253@nixpkgs.nixlore.dev>
In-Reply-To: <21306@nixpkgs.nixlore.dev>
References: <21306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21306#issuecomment-268261253
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some invocations of gzip do seem to cause non-reproducible outputs, so yes, in some cases it does solve a problem.  I also thought it might make more sense to do this some other way ...
