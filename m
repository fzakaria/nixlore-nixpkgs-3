From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: 3.5.9 -> 4.0
Date: Mon, 26 Dec 2016 23:36:31 +0000
Message-ID: <21430.c269249199@nixpkgs.nixlore.dev>
In-Reply-To: <21430@nixpkgs.nixlore.dev>
References: <21430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21430#issuecomment-269249199
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

awesome-3.4, awesome-3.5 and awesome-4.0 are not compatible, which means people must adapt their configs to the new version. That's why keeping 3.5 is reasonable.

As for 3.4, there still might be users who haven't migrated to 3.5. (Though, I don't know any usage statistics.)

As for naming, I've just followed the pattern—I'm fine with renaming it to `awesome-4_0` if you like that.
