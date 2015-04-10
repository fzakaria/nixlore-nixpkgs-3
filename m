From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tarsnap module: add options for controlling bandwidth
Date: Fri, 10 Apr 2015 12:00:01 +0000
Message-ID: <7163.c91532533@nixpkgs.nixlore.dev>
In-Reply-To: <7163@nixpkgs.nixlore.dev>
References: <7163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7163#issuecomment-91532533
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a matter of discoverability, IMO. You can do everything with extraConfig, after all, seeing as all the options are trivial mappings. Bandwidth options are special, though, because you're charged by the byte.
