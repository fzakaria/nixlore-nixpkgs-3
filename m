From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No output defined for shell (bash/zsh/fish) completion files
Date: Sat, 10 Dec 2016 23:49:02 +0000
Message-ID: <21053.c266250794@nixpkgs.nixlore.dev>
In-Reply-To: <21053@nixpkgs.nixlore.dev>
References: <21053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21053#issuecomment-266250794
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far we've put it in `bin`. I don't think there's much need to have a separate output for that since the completion files are quite small, I think.
