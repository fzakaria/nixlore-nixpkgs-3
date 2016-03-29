From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] containers: hostbridge and IPv6
Date: Tue, 29 Mar 2016 17:24:51 +0000
Message-ID: <14018.c203010288@nixpkgs.nixlore.dev>
In-Reply-To: <14018@nixpkgs.nixlore.dev>
References: <14018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14018#issuecomment-203010288
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that this is yet missing a `wants`/`after` per to start containers with hostbridge option only after the network devices are started. Maybe I can integrate parts of #3021 to do that.
