From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Consul Startup Dependency
Date: Sun, 04 Oct 2015 10:34:27 +0000
Message-ID: <10192.c145335768@nixpkgs.nixlore.dev>
In-Reply-To: <10192@nixpkgs.nixlore.dev>
References: <10192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10192#issuecomment-145335768
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's what the `systemdDevices` is for in that same line... what exact dependency should it have for you? udev-settle is quite generic and only run at boot time.
