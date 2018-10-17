From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: Fix type-1 support, used wrong directory
Date: Wed, 17 Oct 2018 14:43:17 +0000
Message-ID: <48559.c430656931@nixpkgs.nixlore.dev>
In-Reply-To: <48559@nixpkgs.nixlore.dev>
References: <48559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48559#issuecomment-430656931
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Appimages will not work for users of 18.09. I don't know if that requires a backport, though it probably wouldn't hurt
