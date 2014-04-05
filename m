From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use upstream systemd unit files?
Date: Sat, 05 Apr 2014 17:33:56 +0000
Message-ID: <1936.c39645117@nixpkgs.nixlore.dev>
In-Reply-To: <1936@nixpkgs.nixlore.dev>
References: <1936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1936#issuecomment-39645117
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further thought I suspect this generally won't work, unless you can do things like override `ExecStart` in a `baseUnit`, as most units will hard-code `/usr` and friends. But wherever it works we should use it.
