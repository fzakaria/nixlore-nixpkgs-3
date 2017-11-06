From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: 6.8 -> 8.0
Date: Mon, 06 Nov 2017 00:29:36 +0000
Message-ID: <31298.c342018860@nixpkgs.nixlore.dev>
In-Reply-To: <31298@nixpkgs.nixlore.dev>
References: <31298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31298#issuecomment-342018860
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thanks.

Re: dependencies — well, there are tests, and there is a mechanism of replacing a dependency with a system-wide one (when I tried to package 7.x that was complicated, and eventually I got stuck when I couldn't understand which test failures were real). Adding proper versions to Nixpkgs is the relatively easy part even without automation.
