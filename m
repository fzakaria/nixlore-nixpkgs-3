From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: reload instead of restart
Date: Tue, 25 Apr 2017 11:19:58 +0000
Message-ID: <24476.r34532426@nixpkgs.nixlore.dev>
In-Reply-To: <24476@nixpkgs.nixlore.dev>
References: <24476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476#pullrequestreview-34532426
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As far as I understand, user overrides of `config.systemd.services.nginx.*` won't trigger service restart anymore. This should be noted in release notes.

Thought, I don't know of wild uses of such overrides for nginx.
