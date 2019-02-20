From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: build diff-highlight if Perl support is enabled
Date: Wed, 20 Feb 2019 00:34:24 +0000
Message-ID: <56069.c465369613@nixpkgs.nixlore.dev>
In-Reply-To: <56069@nixpkgs.nixlore.dev>
References: <56069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56069#issuecomment-465369613
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delroth the easiest way I know how to avoid this is to base all your commits on the merge-base of both branches you want to switch between, usually staging and master.
