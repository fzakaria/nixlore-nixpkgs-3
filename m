From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Coreutils/gettext on darwin take 2
Date: Sun, 08 Sep 2013 08:46:42 +0000
Message-ID: <939.c24017338@nixpkgs.nixlore.dev>
In-Reply-To: <939@nixpkgs.nixlore.dev>
References: <939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/939#issuecomment-24017338
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is fine from my point of view. Comments from some other darwin users? (It's stdenv change on darwin.)

In the long run I think you (darwin users) might prefer to construct a purer stdenv #874. I'm sure it would take nontrivial work, but I believe it would greatly reduce these cases that things work differently for different users (and they have to meddle with xcode installs, etc.)
