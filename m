From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rewrite acpid module in a more generic way
Date: Mon, 18 Jan 2016 21:21:53 +0000
Message-ID: <12458.c172656804@nixpkgs.nixlore.dev>
In-Reply-To: <12458@nixpkgs.nixlore.dev>
References: <12458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12458#issuecomment-172656804
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With that patch applied, how do users discovers which events exist? I.e. how do I know there is such as a thing as `cdNextEvent`? The old code defined an explicit option for this which showed up in the manual, but the new code doesn't seem to do that.
