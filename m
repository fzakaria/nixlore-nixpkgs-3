From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd.timers: automatically convert string to list
Date: Sat, 22 Oct 2016 22:07:24 +0000
Message-ID: <19668.c255556878@nixpkgs.nixlore.dev>
In-Reply-To: <19668@nixpkgs.nixlore.dev>
References: <19668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19668#issuecomment-255556878
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still got problems with `nix-env` that doesn’t like deprecation throws, but I just thought that until that works, we can create something like `throwDeprecationWarning = identity`.
