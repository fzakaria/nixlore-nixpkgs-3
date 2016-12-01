From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: init at 1.31
Date: Thu, 01 Dec 2016 18:00:42 +0000
Message-ID: <20807.c264245996@nixpkgs.nixlore.dev>
In-Reply-To: <20807@nixpkgs.nixlore.dev>
References: <20807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20807#issuecomment-264245996
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct solution would be to fix `xdotool` of course :) I'm fine with merging this as `x86_64` only if we add an `assert` with a error message and a `TODO` why `i686` is disabled.
