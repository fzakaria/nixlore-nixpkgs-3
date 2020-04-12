From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Redmine server options
Date: Sun, 12 Apr 2020 12:17:04 +0000
Message-ID: <85003.c612605579@nixpkgs.nixlore.dev>
In-Reply-To: <85003@nixpkgs.nixlore.dev>
References: <85003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85003#issuecomment-612605579
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pvgoran looking good :+1: I'll test this in the next week or two.

If you're a `redmine` user do you have capacity and ability to test this: https://github.com/NixOS/nixpkgs/pull/84823 as well? Of specialnote to you is the following line in https://github.com/aanderse/nixpkgs/blob/8eefb7ce147bccc9ef4a17175455fe0bc9bcaab1/pkgs/applications/version-management/redmine/default.nix
```
groups = [ "development" "ldap" "markdown" "minimagick" "openid" "test" ];
```
