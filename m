From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidprompt: init at 2018-05-21
Date: Wed, 18 Sep 2019 12:15:53 +0000
Message-ID: <66429.r289871439@nixpkgs.nixlore.dev>
In-Reply-To: <66429@nixpkgs.nixlore.dev>
References: <66429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66429#pullrequestreview-289871439
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Why is the script installed at `$out/share/{bash,zsh}/plugins/liquidprompt/`? As far as I know, those are not standard locations, and it may make it difficult to start the script. I would rather install at `$out/bin`.
