From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various small crossDrv fixes
Date: Thu, 13 Apr 2017 21:46:33 +0000
Message-ID: <24871.c294030202@nixpkgs.nixlore.dev>
In-Reply-To: <24871@nixpkgs.nixlore.dev>
References: <24871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24871#issuecomment-294030202
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314, your branch's commits subsume commits from what branch? Do you mean you want to coordinate the native-mass-rebuild-triggering changes? I've got some small (but crucial to crossDrv) changes to glibc, I think, as well as some fixing the very broken mingw32 target platforms. I'll try to extricate these from my backlog and make it my next PR.

Also take a look at the proposals on issue #21191 and tell me which you feel is best and I may PR a fix.
