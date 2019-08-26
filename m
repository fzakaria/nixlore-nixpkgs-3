From: "Amar1729" <Amar1729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] android-file-transfer: get working for darwin
Date: Mon, 26 Aug 2019 16:53:04 +0000
Message-ID: <67301.c524937850@nixpkgs.nixlore.dev>
In-Reply-To: <67301@nixpkgs.nixlore.dev>
References: <67301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67301#issuecomment-524937850
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this package isn't strictly "broken by the addition of `wrapQtAppsHook`", I think it still is related to #65399 since it's trying and failing to wrap a Qt app
