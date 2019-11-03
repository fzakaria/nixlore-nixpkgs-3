From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smplayer: 19.5.0 -> 19.10.0
Date: Sun, 03 Nov 2019 13:47:29 +0000
Message-ID: <72660.c549138208@nixpkgs.nixlore.dev>
In-Reply-To: <72660@nixpkgs.nixlore.dev>
References: <72660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72660#issuecomment-549138208
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. But the default would need to be in propagatedBuildInputs and _I suppose_ it wasn't done before because we didn't want to "force" one or the other into users' profiles.
I'll just add some context in `longDescription`.
