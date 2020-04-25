From: "deepbluev7" <deepbluev7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nheko: 0.6.4 -> 0.7.1
Date: Sat, 25 Apr 2020 08:59:23 +0000
Message-ID: <85922.c619346496@nixpkgs.nixlore.dev>
In-Reply-To: <85922@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922#issuecomment-619346496
X-GitHub-Login: deepbluev7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bqv clang-6 is just the minimum version, anything newer should work (or even apple clang in Xcode 10.2+). But the CI job used clang-5, which seems to be too old.
