From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: Set cabundle in configure. Closes #3382
Date: Tue, 20 Jan 2015 13:45:45 +0000
Message-ID: <3384.c70654857@nixpkgs.nixlore.dev>
In-Reply-To: <3384@nixpkgs.nixlore.dev>
References: <3384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3384#issuecomment-70654857
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gather our `pkgs.curl` should not use this option by default (and use the env variable instead). Are there some other reasons to keep the option?
