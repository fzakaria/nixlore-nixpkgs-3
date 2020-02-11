From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechatScripts.weechat-matrix: unstable-2019-11-10 -> unstable-2020-01-21
Date: Tue, 11 Feb 2020 09:00:03 +0000
Message-ID: <79669.c584533559@nixpkgs.nixlore.dev>
In-Reply-To: <79669@nixpkgs.nixlore.dev>
References: <79669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79669#issuecomment-584533559
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python.withPackages (_: [ weechat-matrix ])` should be sufficient there, no need to explicitly pass `propagatedBuildInputs` around
