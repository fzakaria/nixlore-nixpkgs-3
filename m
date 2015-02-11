From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Stop writing to obsolete /proc/sys/kernel/hotplug
Date: Wed, 11 Feb 2015 04:47:58 +0000
Message-ID: <6282.c73833932@nixpkgs.nixlore.dev>
In-Reply-To: <6282@nixpkgs.nixlore.dev>
References: <6282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6282#issuecomment-73833932
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To disable it, I need to set `UEVENT_HELPER_PATH` to the empty string. How can I do that? `""` doesn't work.
