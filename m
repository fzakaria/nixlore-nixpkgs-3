From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orange Pi One - ARM install.
Date: Tue, 17 Oct 2017 01:00:46 +0000
Message-ID: <29569.c337086402@nixpkgs.nixlore.dev>
In-Reply-To: <29569@nixpkgs.nixlore.dev>
References: <29569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29569#issuecomment-337086402
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest commit on the `dts` [reverts changes that made the ethernet work](https://github.com/torvalds/linux/commit/fe45174b72aead678da581bab9e9a37c9b26a070)

Your board isn't listed on megous' fork, and there doesn't seem to be any details on the sunxi wiki about mainlined ethernet. Though H2+ seems to be somewhat the same thing than H3. The fork could work, if you have the time to wait for the build. On my Orange Pi PC, I believe it's about a full day.
