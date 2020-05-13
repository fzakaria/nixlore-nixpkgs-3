From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skopeo: add wrapper
Date: Wed, 13 May 2020 07:52:07 +0000
Message-ID: <87659.c627814346@nixpkgs.nixlore.dev>
In-Reply-To: <87659@nixpkgs.nixlore.dev>
References: <87659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87659#issuecomment-627814346
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But we can still change the policy file path on CLI which doesn't seem to be possible for the `storage.conf` file. Moreover, if `rootless` is enabled, our `storage.conf` file will not be used.
So, forget what I said and let's do it with the wrapper.
