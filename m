From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brook: init at 20190401
Date: Wed, 10 Apr 2019 14:06:30 +0000
Message-ID: <59201.c481705715@nixpkgs.nixlore.dev>
In-Reply-To: <59201@nixpkgs.nixlore.dev>
References: <59201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59201#issuecomment-481705715
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on MacOS (although upstream says it's supported). Please either fix the darwin build (unfortunately I cannot help with that, don't have a Mac) or set  `platforms = platforms.linux;` until someone else does.
