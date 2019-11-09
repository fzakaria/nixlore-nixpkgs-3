From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.10.0 -> 0.11.0
Date: Sat, 09 Nov 2019 15:34:05 +0000
Message-ID: <73104.c552110705@nixpkgs.nixlore.dev>
In-Reply-To: <73104@nixpkgs.nixlore.dev>
References: <73104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73104#issuecomment-552110705
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting, did you try to build `python3Packages.sequoia` or just `sequoia`? A Google search implies this is a common python issue with older versions of SSL and / or the missing `security` optional dependency for Python...
