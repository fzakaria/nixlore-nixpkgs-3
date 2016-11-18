From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Kdepim 16.08
Date: Fri, 18 Nov 2016 15:57:34 +0000
Message-ID: <20531.c261566943@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531#issuecomment-261566943
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Extending PATH or LIBEXEC_PATH does not help.

It is unlikely that kmail is looking there. Most applications and libraries look for internal components by searching relative to the Qt install path. It will probably be necessary to patch QtWebEngine or kdepim or kmail to look somewhere else.
