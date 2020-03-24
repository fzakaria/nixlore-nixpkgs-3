From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: Fix StartupWMClass
Date: Tue, 24 Mar 2020 12:06:35 +0000
Message-ID: <83274.r380245195@nixpkgs.nixlore.dev>
In-Reply-To: <83274@nixpkgs.nixlore.dev>
References: <83274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83274#pullrequestreview-380245195
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can't test this change because of the platform. But some searching around does seem to indicate the string should not be quoted. This is not explicitly called out in the [freedesktop specification](https://specifications.freedesktop.org/desktop-entry-spec/1.1/ar01s03.html) but can be read between the lines, all ASCII characters allowed, no info about escaping quotes.

Reviewed-by: toonn <toonn@users.noreply.github.com>
