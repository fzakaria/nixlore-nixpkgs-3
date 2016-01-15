From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: use libstdc++ from host, not steam runtime
Date: Fri, 15 Jan 2016 12:05:56 +0000
Message-ID: <12029.c171944773@nixpkgs.nixlore.dev>
In-Reply-To: <12029@nixpkgs.nixlore.dev>
References: <12029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12029#issuecomment-171944773
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a [patchset](https://github.com/NixOS/nixpkgs/pull/12404) to allow those who absolutely need it enable new `libstdc++` -- this seems the best solution for now, after all (although sadly many things would not work).
