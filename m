From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working (DBus permission issue)
Date: Wed, 18 Jan 2017 04:23:50 +0000
Message-ID: <20864.c273379457@nixpkgs.nixlore.dev>
In-Reply-To: <20864@nixpkgs.nixlore.dev>
References: <20864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20864#issuecomment-273379457
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 For me, the issue was resolved after a DBus restart. The original post suggests that the issue wasn't solved by a reboot for @lheckemann, though.

It has kept working for me after reboots, but I don't know whether this is just because I manually restarted DBus once, or whether it would automatically work after a reboot anyway.
