From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spice-vdagent: 90s timeout on shutdown/reboot
Date: Tue, 21 Apr 2020 06:15:53 +0000
Message-ID: <85235.c616975497@nixpkgs.nixlore.dev>
In-Reply-To: <85235@nixpkgs.nixlore.dev>
References: <85235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85235#issuecomment-616975497
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems it's a general problem with currentl spice-vdagent:

https://bugzilla.redhat.com/show_bug.cgi?id=1813667

https://gitlab.freedesktop.org/spice/linux/vd_agent/issues/18 and according merge https://gitlab.freedesktop.org/spice/linux/vd_agent/-/merge_requests/7
