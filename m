From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working (DBus permission issue)
Date: Sat, 24 Dec 2016 18:53:06 +0000
Message-ID: <20864.c269096073@nixpkgs.nixlore.dev>
In-Reply-To: <20864@nixpkgs.nixlore.dev>
References: <20864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20864#issuecomment-269096073
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An update: as a result of #19034 I went to investigate whether *restarting* the DBus daemon solves the problem. I managed to crash my system that way, but yes, after a restart of the daemon, the service works fine. It's only *reloading* the configuration that causes a problem.
