From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r: patch to fix compile error if Boost > 1.55
Date: Tue, 26 Nov 2019 22:02:11 +0000
Message-ID: <74251.c558836376@nixpkgs.nixlore.dev>
In-Reply-To: <74251@nixpkgs.nixlore.dev>
References: <74251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74251#issuecomment-558836376
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Boost 1.55 has `noncopyable`in the main namespace](https://www.boost.org/doc/libs/1_55_0/libs/utility/utility.htm), [Boost 1.56 has it in Boost.Core](https://www.boost.org/doc/libs/1_56_0/libs/utility/utility.htm).
