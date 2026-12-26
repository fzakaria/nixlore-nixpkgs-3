From: "Mr-Stoneman" <Mr-Stoneman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapp: 1.0.2 -> 1.2.1
Date: Sat, 26 Dec 2026 13:05:08 +0000
Message-ID: <606243.c8093717071@nixpkgs.nixlore.dev>
In-Reply-To: <606243@nixpkgs.nixlore.dev>
References: <606243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606243#issuecomment-8093717071
X-GitHub-Login: Mr-Stoneman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226130508.5GUiEq0HT0QzOZ-u483Fy8DhsY4mIsgelirnUN41ik0@z>

Seems like some test cant find CA certificates and fail because of that.
I am a bit confused why this is only happening to me.
Did you run `nixpkgs-review` on `aarch64-darwin`, `x86_64-linux` or both?
