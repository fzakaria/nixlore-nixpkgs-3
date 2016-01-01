From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager tries to execute /sbin/modprobe
Date: Fri, 01 Jan 2016 23:04:56 +0000
Message-ID: <12063.c168347481@nixpkgs.nixlore.dev>
In-Reply-To: <12063@nixpkgs.nixlore.dev>
References: <12063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12063#issuecomment-168347481
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or lookup modprobe in $PATH?

Maybe it's just me, but I feel hardcoding NixOS specific /run/... paths is just as ugly as having /sbin/... paths (even though it makes little sense to run nixpkgs networkmanager on non-NixOS).
