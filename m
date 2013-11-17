From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Awesome: fix issue with awesome-client, add expression for 3.5
Date: Sun, 17 Nov 2013 10:24:59 +0000
Message-ID: <1212.c28646006@nixpkgs.nixlore.dev>
In-Reply-To: <1212@nixpkgs.nixlore.dev>
References: <1212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1212#issuecomment-28646006
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viric: The configuration syntax with 3.5 is not compatible with 3.4. I opted to add a new expression instead of updating the existing one because it is a breaking change.

@cpages: Yes, `lgi` gave me some serious difficulties. Even getting `xcb-util-cursor` to build was a bit of a pain.
