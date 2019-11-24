From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.wordpress: port to python
Date: Sun, 24 Nov 2019 16:14:25 +0000
Message-ID: <73993.c557903202@nixpkgs.nixlore.dev>
In-Reply-To: <73993@nixpkgs.nixlore.dev>
References: <73993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73993#issuecomment-557903202
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmilata I added you to the maintainers list, and also did some more refactoring to use assertions and `get_unit_info` instead of all the inline `grep` commands - looks much cleaner now.

@worldofpeace, @mmilata, PTAL.
