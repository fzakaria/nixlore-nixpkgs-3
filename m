From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 2.8.5 -> 3.0
Date: Sun, 20 Mar 2016 00:00:35 +0000
Message-ID: <13977.c198810742@nixpkgs.nixlore.dev>
In-Reply-To: <13977@nixpkgs.nixlore.dev>
References: <13977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13977#issuecomment-198810742
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a first step this PR should probably explicitly set all the broken packages by passing `{ ffmpeg = ffmpeg_2; }` and then notify their maintainers. That way they can update their packages at their own pace.
