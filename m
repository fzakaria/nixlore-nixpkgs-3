From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eglibc: Remove as it is now defunct
Date: Tue, 10 Mar 2015 16:24:51 +0000
Message-ID: <6735.c78090069@nixpkgs.nixlore.dev>
In-Reply-To: <6735@nixpkgs.nixlore.dev>
References: <6735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6735#issuecomment-78090069
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wondering if it's worth moving these kind of projects under an attic attribute set without recurseIntoAttrs, in general. I always feel bad for dropping such contributions. Given the laziness it doesn't cost us anything to move them to an attic attribute set.
