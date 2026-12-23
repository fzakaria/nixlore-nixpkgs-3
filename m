From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwaita-fonts: install fonts directly without Meson or Ninja
Date: Wed, 23 Dec 2026 12:15:38 +0000
Message-ID: <606359.r6479004228@nixpkgs.nixlore.dev>
In-Reply-To: <606359@nixpkgs.nixlore.dev>
References: <606359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606359#pullrequestreview-6479004228
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I personally don't think it's a good idea to use anything but the recommended build system proposed by upstream, even if it's currently just doing something trivial.

This could break with any update and just puts extra burden on maintainers with future updates.
