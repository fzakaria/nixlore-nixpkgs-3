From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exa: init at git 2016-02-15
Date: Tue, 16 Feb 2016 12:20:09 +0000
Message-ID: <13015.c184661489@nixpkgs.nixlore.dev>
In-Reply-To: <13015@nixpkgs.nixlore.dev>
References: <13015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13015#issuecomment-184661489
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehegnes Personally, I would put it in `pkgs/tools/misc/`, because that's where `coreutils` (where the real `ls` is) and `findutils` (similar type of programs) are. But I can see how the appropriate place can be subjective!

Apart from the comment about updating the date and the question about where to place it, it looks good to me!
