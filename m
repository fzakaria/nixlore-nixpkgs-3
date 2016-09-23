From: "winksaville" <winksaville@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vim_configurable to vim 8.0005
Date: Fri, 23 Sep 2016 16:22:27 +0000
Message-ID: <18801.c249237567@nixpkgs.nixlore.dev>
In-Reply-To: <18801@nixpkgs.nixlore.dev>
References: <18801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18801#issuecomment-249237567
X-GitHub-Login: winksaville
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 I've updated the pull request to remove python_framework.patch.

If a user 'manually' changed `version` to 7.4.826 or some other earlier version, would vim no longer 'work' on darwin? If so should we instead conditionally apply python_framework.patch?
