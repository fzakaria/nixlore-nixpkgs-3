From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: reorder outputs to avoid cycle reference on OSX. fix #17092
Date: Thu, 21 Jul 2016 10:51:36 +0000
Message-ID: <17138.c234220577@nixpkgs.nixlore.dev>
In-Reply-To: <17138@nixpkgs.nixlore.dev>
References: <17138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17138#issuecomment-234220577
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would go for just `[ "out" "man" ]`, at least looking at the contents on Linux. Don't know if darwin places some extra stuff that would benefit splitting.
