From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpsd 3.17
Date: Thu, 28 Jun 2018 23:00:49 +0000
Message-ID: <35604.c401198183@nixpkgs.nixlore.dev>
In-Reply-To: <35604@nixpkgs.nixlore.dev>
References: <35604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35604#issuecomment-401198183
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also like to tackle  `# TODO: put the X11 deps behind a guiSupport parameter for headless support` cause this brings lots of deps to headless arm builds.

I've also found out we're missing PPS support, going to try package pps-tools as well.
