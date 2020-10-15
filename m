From: "jahkeup" <jahkeup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Thu, 15 Oct 2020 21:41:39 +0000
Message-ID: <6860.c709605901@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-709605901
X-GitHub-Login: jahkeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still needs to be addressed (either by the wrapper or by patching the package, maybe both).

I've been using the same trick as @bencef and it works well enough, but it'd have been great to have the package itself or the wrapper handle users' additional plugin paths out of the box.
