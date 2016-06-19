From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Netsurf: init at 3.5
Date: Sun, 19 Jun 2016 23:41:43 +0000
Message-ID: <16347.c227027520@nixpkgs.nixlore.dev>
In-Reply-To: <16347@nixpkgs.nixlore.dev>
References: <16347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16347#issuecomment-227027520
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I have namespaced all the libs with `netsurf.` to reduce the namespace pollution at the toplevel. Is this what you meant?

While these libraries are not currently used applications other than netsurf, they are actively developed, and may be used later. It would be nice to package them separately (like now) rather than have a single `netsurf` package.
