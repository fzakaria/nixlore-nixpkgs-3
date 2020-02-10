From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechatScripts.weechat-matrix: unstable-2019-11-10 -> unstable-2020-01-21
Date: Mon, 10 Feb 2020 00:46:57 +0000
Message-ID: <79669.c583915842@nixpkgs.nixlore.dev>
In-Reply-To: <79669@nixpkgs.nixlore.dev>
References: <79669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79669#issuecomment-583915842
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missed a dependency for the SSO helper that wasn't actually affecting anything because it was coming in indirectly via `requests`... Python packaging is a mess.

@GrahamcOfBorg build weechatScripts.weechat-matrix

cc @tilpner
