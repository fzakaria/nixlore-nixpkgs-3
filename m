From: "cacfd3a" <cacfd3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRA 20180307 fails to run mods on Gentoo Linux
Date: Tue, 19 Feb 2019 17:27:09 +0000
Message-ID: <38925.c465229942@nixpkgs.nixlore.dev>
In-Reply-To: <38925@nixpkgs.nixlore.dev>
References: <38925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38925#issuecomment-465229942
X-GitHub-Login: cacfd3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/mono/mono/issues/6752#issuecomment-365212655

Something with terminfo. Don't know what it means. But the reported fix worked for me. Run
```export TERM=xterm```

And try to run OpenRA again.
