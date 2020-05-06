From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MIME-type association: Calibre regularly makes itself the default application
Date: Wed, 06 May 2020 23:56:40 +0000
Message-ID: <85587.c624951856@nixpkgs.nixlore.dev>
In-Reply-To: <85587@nixpkgs.nixlore.dev>
References: <85587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85587#issuecomment-624951856
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like `xdg-desktop-menu install` is the culprit. I got the issue as one point, but am no longer seeing it. Could you try out https://github.com/NixOS/nixpkgs/pull/87152 and see if that fixes it?
