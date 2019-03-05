From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2018 -> 2018-final
Date: Tue, 05 Mar 2019 00:23:35 +0000
Message-ID: <56797.c469482464@nixpkgs.nixlore.dev>
In-Reply-To: <56797@nixpkgs.nixlore.dev>
References: <56797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56797#issuecomment-469482464
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we disable Biber's tests on ARM?

I would imagine biber needs a working TextBibTeX to operate, so this would probably just break at runtime.
