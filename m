From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 61.0.3163.100 -> 62.0.3202.62
Date: Fri, 20 Oct 2017 22:05:33 +0000
Message-ID: <30603.c338333305@nixpkgs.nixlore.dev>
In-Reply-To: <30603@nixpkgs.nixlore.dev>
References: <30603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30603#issuecomment-338333305
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a bug in Gentoo about this: https://bugs.gentoo.org/633452, leading to this change: https://chromium-review.googlesource.com/c/chromium/src/+/603127 - from the commit message, we could probably try to revert it...
