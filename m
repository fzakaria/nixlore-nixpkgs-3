From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-oss: init at 1.44.2
Date: Mon, 27 Apr 2020 17:31:06 +0000
Message-ID: <86122.c620126649@nixpkgs.nixlore.dev>
In-Reply-To: <86122@nixpkgs.nixlore.dev>
References: <86122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86122#issuecomment-620126649
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to test vscode with Wayland support and for that I need to build electron from source and vscode from source. That's why I decided to make a package to make process reproducible.

At the same time I feel much better if distro provides package, instead of third party vendor (even if that vendor is Microsoft). I feel like too many projects these days only provide binary releases and only support some mainstream distros. And then they call these binary releases open source, where you have source, but it's really hard to build actual source, as they do not provide clear instructions how to do the build.
