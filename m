From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile gtk2hs-buildtools with GHCJS
Date: Mon, 14 Sep 2015 14:08:16 +0000
Message-ID: <9175.c140087092@nixpkgs.nixlore.dev>
In-Reply-To: <9175@nixpkgs.nixlore.dev>
References: <9175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9175#issuecomment-140087092
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct me if I'm wrong, but this does not actually appear to be an issue with Nix. I installed GHCJS manually (following the [Quick Start](https://github.com/ghcjs/ghcjs/tree/8c35cc8631dda184bcbf29ee34bfc7cd1b656edd#quick-start) instructions) on a fresh VM and it still threw this error. I've reported it at ghcjs/ghcjs#395.
