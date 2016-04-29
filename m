From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consoletools: copy utils to bin
Date: Fri, 29 Apr 2016 02:22:42 +0000
Message-ID: <15050.c215612817@nixpkgs.nixlore.dev>
In-Reply-To: <15050@nixpkgs.nixlore.dev>
References: <15050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15050#issuecomment-215612817
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder, does overriding the entire `installPhase` affect the output at all? Are you sure that whatever it used to install into the output is included still?
