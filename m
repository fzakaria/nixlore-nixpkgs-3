From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl_16_1_2: Adopt upstream error handling patch
Date: Mon, 23 Apr 2018 19:51:13 +0000
Message-ID: <39380.c383700768@nixpkgs.nixlore.dev>
In-Reply-To: <39380@nixpkgs.nixlore.dev>
References: <39380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39380#issuecomment-383700768
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only overrides `threadSupport` for the ecl version that is pinned at `16_1_2`, specially for `maxima-ecl`.
