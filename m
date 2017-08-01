From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: define firefox settings from about:config declaratively
Date: Tue, 01 Aug 2017 23:33:55 +0000
Message-ID: <21244.c319525933@nixpkgs.nixlore.dev>
In-Reply-To: <21244@nixpkgs.nixlore.dev>
References: <21244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21244#issuecomment-319525933
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, Firefox only reads the default preferences from `/usr/lib/firefox` making the configuration change impossible without recompiling Firefox. There exists a patch but it was not accepted very warmly, see [bug 1170092](https://bugzilla.mozilla.org/show_bug.cgi?id=1170092). We could apply the patch locally, as RHEL probably does; it would not be very useful for `-bin` packages, though.
