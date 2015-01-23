From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Fri, 23 Jan 2015 09:23:40 +0000
Message-ID: <2281.c71167264@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-71167264
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is discussed on the dev list, @vcunat you are doing a great job on this, but I wonder if we could get a list of the current pain points.

When I did the initial set of changes, I believed i was pretty close to a deterministic system stdenv, so I feel that we should be able to get there if we just get the latest issues fleshed out.  If there was a list of things that still needs to be fixed, I might be able to block out some time to take a crack at it.

Is there a particular set of issues that are currently hard to fix?
