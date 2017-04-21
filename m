From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: Expose interactive shell scripts
Date: Fri, 21 Apr 2017 10:16:25 +0000
Message-ID: <25080.c296153232@nixpkgs.nixlore.dev>
In-Reply-To: <25080@nixpkgs.nixlore.dev>
References: <25080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25080#issuecomment-296153232
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't install them to out but rather to `$bin`. Then this `outputsToInstall` hackery isn't needed.
