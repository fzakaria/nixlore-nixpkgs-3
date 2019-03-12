From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-patchelf: don't use grep -q, as it causes Broken pipe
Date: Tue, 12 Mar 2019 23:18:00 +0000
Message-ID: <56958.c472217466@nixpkgs.nixlore.dev>
In-Reply-To: <56958@nixpkgs.nixlore.dev>
References: <56958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56958#issuecomment-472217466
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig I'll merge this in a week if you don't object. I can't find shorter solution, which would work with `pip list` example above.

It requires rebuilding Qt, so I'll leave this for `staging` job.
