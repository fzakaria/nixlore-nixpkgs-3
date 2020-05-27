From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speech-denoiser: fixup prefix
Date: Wed, 27 May 2020 11:45:10 +0000
Message-ID: <88978.c634606154@nixpkgs.nixlore.dev>
In-Reply-To: <88978@nixpkgs.nixlore.dev>
References: <88978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88978#issuecomment-634606154
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar lv2 plugins need to be in "out"/lib/lv2 for programs to find them.
This one wasn't.
