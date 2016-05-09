From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: 1.0.6 -> 1.6.6
Date: Mon, 09 May 2016 18:30:04 +0000
Message-ID: <15310.c217948483@nixpkgs.nixlore.dev>
In-Reply-To: <15310@nixpkgs.nixlore.dev>
References: <15310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15310#issuecomment-217948483
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it should be same. Maybe the new option only exists in NixOS unstable release (git master)? Both NixOS 15.09 and 16.03 seems to have only the useChroot option documented ("man configuration.nix"). (I just checked.)
