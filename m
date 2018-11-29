From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: fix missing libatk-bridge-2.0.so.0
Date: Thu, 29 Nov 2018 06:54:05 +0000
Message-ID: <51060.c442726101@nixpkgs.nixlore.dev>
In-Reply-To: <51060@nixpkgs.nixlore.dev>
References: <51060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51060#issuecomment-442726101
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is Probably Fine™, but we may want to check the library list against https://github.com/AppImage/AppImages/blob/master/excludelist in the future instead of adding what seems necessary.
