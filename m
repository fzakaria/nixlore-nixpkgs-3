From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utf8proc: 2.2.0 -> 2.3.0
Date: Mon, 06 May 2019 12:24:22 +0000
Message-ID: <59724.c489601613@nixpkgs.nixlore.dev>
In-Reply-To: <59724@nixpkgs.nixlore.dev>
References: <59724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59724#issuecomment-489601613
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built `julia_11` locally. `julia` could not complete because it got killed by the oom_reaper during the `stress` test (in a 16GiB VM!) but it went through the whole build phase without issue nonetheless
