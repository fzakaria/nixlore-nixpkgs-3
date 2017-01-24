From: "canndrew" <canndrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] trezord: init at 1.2.0
Date: Tue, 24 Jan 2017 05:01:57 +0000
Message-ID: <22054.c274710506@nixpkgs.nixlore.dev>
In-Reply-To: <22054@nixpkgs.nixlore.dev>
References: <22054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22054#issuecomment-274710506
X-GitHub-Login: canndrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed darwin related things in that patch, but it's marked as linux only.

The line is `if (`**`NOT`**` ${CMAKE_SYSTEM_NAME} MATCHES "Darwin")`, so it effects non-darwin systems.
