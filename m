From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral: 0.6.4 -> 1.1.0
Date: Tue, 26 May 2020 03:23:36 +0000
Message-ID: <88698.c633787624@nixpkgs.nixlore.dev>
In-Reply-To: <88698@nixpkgs.nixlore.dev>
References: <88698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88698#issuecomment-633787624
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's a better way to handle the wrapperargs as well not having to redo them when  `pythonPackages.maestral` is a `propagatedBuildInput` but I need to check it out. Will only be later this week.
