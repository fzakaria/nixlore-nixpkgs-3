From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] audiobookshelf: 2.39.0 -> 3.0.0
Date: Tue, 22 Dec 2026 22:50:37 +0000
Message-ID: <605645.c7970752925@nixpkgs.nixlore.dev>
In-Reply-To: <605645@nixpkgs.nixlore.dev>
References: <605645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605645#issuecomment-7970752925
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this kind of major version upgrades with explicitly breaking changes should not be done in a stable branch. What's the point of a stable branch if consumers can't rely on it being... stable / not break their workflows.
