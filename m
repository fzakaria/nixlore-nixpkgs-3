From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make NIX_PATH configurable
Date: Sun, 03 Aug 2014 13:42:24 +0000
Message-ID: <3440.c50990793@nixpkgs.nixlore.dev>
In-Reply-To: <3440@nixpkgs.nixlore.dev>
References: <3440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3440#issuecomment-50990793
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I'm against this patch. As mentioned in #3426 (similar problem) I prefer there was a way to override attribute sets that are not nixos options, rather than add an option for every environment variable.
