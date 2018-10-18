From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: seperate weechat-unwrapped from wrapper
Date: Thu, 18 Oct 2018 04:30:40 +0000
Message-ID: <44102.c430871709@nixpkgs.nixlore.dev>
In-Reply-To: <44102@nixpkgs.nixlore.dev>
References: <44102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44102#issuecomment-430871709
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose it's all okay if there's documentation (which looks well written for weechat!) My main beef with wrappers is that you almost always have to end up digging into the source to figure out how to configure them - when most other distros just give you a package that *just works*.

So the original reason for this was to avoid large closures, correct? I assume most distros would just ship with every possible language weechat supports but that could be huge.
