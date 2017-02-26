From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [doc] Add example on how to override compile flags for a package
Date: Sun, 26 Feb 2017 14:12:47 +0000
Message-ID: <23123.c282558575@nixpkgs.nixlore.dev>
In-Reply-To: <23123@nixpkgs.nixlore.dev>
References: <23123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23123#issuecomment-282558575
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer I think you could be a bit more explicit about what this env var does. It passes the flag directly to the compiler, and therefore it typically won't be shown during configuration as you found out. I think this is worth mentioning.
