From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfstrace: init at 0.4.3.2
Date: Mon, 04 Nov 2019 17:14:58 +0000
Message-ID: <72747.c549455784@nixpkgs.nixlore.dev>
In-Reply-To: <72747@nixpkgs.nixlore.dev>
References: <72747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72747#issuecomment-549455784
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yheah, Darwin failure was to be expected with our GCC-specific flags. Probably easier to restrict it to `platforms.linux` if you don't have a local darwin machine to test on @Azulinho (I don't either).
