From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cddlib: 0.94i -> 0.94j
Date: Sun, 05 Aug 2018 17:04:20 +0000
Message-ID: <44508.c410533543@nixpkgs.nixlore.dev>
In-Reply-To: <44508@nixpkgs.nixlore.dev>
References: <44508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44508#issuecomment-410533543
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I explicitly excluded the file with the missing test from the sage patch. I created the branch before the 8.3 update and the file didn't exist in 8.2. My bad.

@GrahamcOfBorg build sage
