From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify segfaults on launch
Date: Mon, 26 Aug 2019 23:16:30 +0000
Message-ID: <66408.c525069263@nixpkgs.nixlore.dev>
In-Reply-To: <66408@nixpkgs.nixlore.dev>
References: <66408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66408#issuecomment-525069263
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the bug again but this time tracked it down to the source - deleting the config folder and relaunching made it work! I thought just clearing cache would work but didn't think to try the config as well.
