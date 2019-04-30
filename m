From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs: 1.3.3 -> 1.4
Date: Tue, 30 Apr 2019 16:20:13 +0000
Message-ID: <60474.r232271076@nixpkgs.nixlore.dev>
In-Reply-To: <60474@nixpkgs.nixlore.dev>
References: <60474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60474#pullrequestreview-232271076
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Linking fails on Darwin. This failed in the past as well, so it is not a regression. 1.4 seems to be fully functional in MacPorts, so it seems it should be possible for us to fix Darwin support.
