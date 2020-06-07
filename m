From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenith: re-enable aarch64
Date: Sun, 07 Jun 2020 17:15:42 +0000
Message-ID: <88616.c640250539@nixpkgs.nixlore.dev>
In-Reply-To: <88616@nixpkgs.nixlore.dev>
References: <88616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88616#issuecomment-640250539
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's not be too hasty in assuming people aren't interested. I know it can seem like ages when you're waiting for a response, but unfortunately, it can take a while for the right person to see a PR, and might take even longer for them to find the time to review it. This is especially true for less widely used platforms such as aarch64.

I built this on my aarch64 system and ran the result. It appears to work fine.

I'd be interested to understand more about why the `CARGO_TARGET_AARCH64_UNKNOWN_LINUX_GNU_LINKER` environment variable needs to be set. I'm guessing one of the crates hard-codes something it shouldn't? If so, it would of course be nice to get a fix upstream at some point, but I don't think that should hold up this PR.

Other than the minor change I suggested in how the environment variable is set, this looks good to me if you're willing to reopen it! :+1:
