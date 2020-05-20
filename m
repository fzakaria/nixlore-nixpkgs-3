From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd: 3.3.20 -> 3.3.21, etcd_3_4: init at 3.4.8
Date: Wed, 20 May 2020 03:18:05 +0000
Message-ID: <88225.c631210514@nixpkgs.nixlore.dev>
In-Reply-To: <88225@nixpkgs.nixlore.dev>
References: <88225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88225#issuecomment-631210514
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need two versions is 3.3 incompatible with 3.4?

For `3.4` the API defaults to v3 and has changes to how it handles crypto.

The modules and tests would seem to need (non-trivial?) changes to support `3.4`.

I'd like to make `3.4` available for other platforms (and NixOS) for now until we can migrate from `3.3` to `3.4`.
