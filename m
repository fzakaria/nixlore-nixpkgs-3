From: "hdonnay" <hdonnay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: add FHS wrapper
Date: Mon, 16 Oct 2017 14:41:02 +0000
Message-ID: <28897.c336908231@nixpkgs.nixlore.dev>
In-Reply-To: <28897@nixpkgs.nixlore.dev>
References: <28897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28897#issuecomment-336908231
X-GitHub-Login: hdonnay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weechat respects the environment variable `WEECHAT_HOME` or the `-d` flag as its config directory, perhaps a wrapper script can just set one of those.

I see after posting this, that you know that.
