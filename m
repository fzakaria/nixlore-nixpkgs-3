From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix aarch64 build
Date: Tue, 26 Nov 2019 00:25:30 +0000
Message-ID: <74015.c558402684@nixpkgs.nixlore.dev>
In-Reply-To: <74015@nixpkgs.nixlore.dev>
References: <74015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74015#issuecomment-558402684
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg timing out on 3600 seconds is to be expected, but the log up to that looks normal (we should do something about the warnings, that recently popped up, at some point)
