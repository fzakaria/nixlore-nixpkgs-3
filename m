From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt56.qtwebengine: make it build
Date: Tue, 28 Jun 2016 18:09:59 +0000
Message-ID: <16561.c229133740@nixpkgs.nixlore.dev>
In-Reply-To: <16561@nixpkgs.nixlore.dev>
References: <16561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16561#issuecomment-229133740
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that nix-env does not like this url:
 http://download.qt.io/community_releases/5.6/5.6.1/.5.6.1-1/qtwebkit-opensource-src-5.6.1.tar.xz
might be because of the /.5.6.1-1 in there.
