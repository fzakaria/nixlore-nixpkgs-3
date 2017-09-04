From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proggyfonts: fix output hash
Date: Mon, 04 Sep 2017 16:27:04 +0000
Message-ID: <28960.c326998124@nixpkgs.nixlore.dev>
In-Reply-To: <28960@nixpkgs.nixlore.dev>
References: <28960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28960#issuecomment-326998124
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably affected by order of filenames returned by `readdir()`, I'd guess.
