From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 1.1.6 -> 1.1.8
Date: Sat, 09 Dec 2017 10:18:07 +0000
Message-ID: <32462.c350444869@nixpkgs.nixlore.dev>
In-Reply-To: <32462@nixpkgs.nixlore.dev>
References: <32462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32462#issuecomment-350444869
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Oh, it did not exist in `build/`, the working directory of the `cmake` build phase.

I have fixed the Darwin build.
