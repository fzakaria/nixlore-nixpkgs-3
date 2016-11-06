From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak finding gstreamer plugins in $NIX_PROFILES
Date: Sun, 06 Nov 2016 12:16:31 +0000
Message-ID: <20207.c258677229@nixpkgs.nixlore.dev>
In-Reply-To: <20207@nixpkgs.nixlore.dev>
References: <20207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20207#issuecomment-258677229
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg added the `outputBin = "dev"` change. Perhaps there was a good reason for using dev instead of bin? @dezgeg, do you expect any breakage if we remove `outputBin = "dev"` and change `--exec-prefix` from `$dev` to `$bin`?
