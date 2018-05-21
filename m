From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeronet: init at 0.6.2
Date: Mon, 21 May 2018 22:43:27 +0000
Message-ID: <40883.c390804969@nixpkgs.nixlore.dev>
In-Reply-To: <40883@nixpkgs.nixlore.dev>
References: <40883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40883#issuecomment-390804969
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This is one of those packages where the authors think its a good idea to bundle everything and do updating from within the application, see HelloZeroNet/ZeroNet#382.

>This is likely going to need quite some patching to get rid of vendored dependencies. They also do some sys.path. manipulation in zeronet.py I saw.

From #31910

You may want to check if your package has a problem with any of that.
