From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-media-sdk references gcc
Date: Tue, 26 May 2020 17:18:19 +0000
Message-ID: <88939.c634160748@nixpkgs.nixlore.dev>
In-Reply-To: <88939@nixpkgs.nixlore.dev>
References: <88939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88939#issuecomment-634160748
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vaguely remember that there were linking problems with the sample binaries, mostly likely due to `share` not being put in rpath.
