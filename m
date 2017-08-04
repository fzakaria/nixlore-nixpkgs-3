From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logrotate fails to build on current master
Date: Fri, 04 Aug 2017 14:46:25 +0000
Message-ID: <27916.c320268113@nixpkgs.nixlore.dev>
In-Reply-To: <27916@nixpkgs.nixlore.dev>
References: <27916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27916#issuecomment-320268113
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah unset CPP—it's trying to use that to build C code, not merely preprocess. But that's quite the upstream bug; I'm curious what's calling it.
