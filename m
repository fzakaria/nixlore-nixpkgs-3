From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please create a "fetchgitee"
Date: Sun, 01 Sep 2019 12:25:38 +0000
Message-ID: <67883.c526914665@nixpkgs.nixlore.dev>
In-Reply-To: <67883@nixpkgs.nixlore.dev>
References: <67883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67883#issuecomment-526914665
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked and it seems to be more complicated than that. fetchFromGitHub uses `${baseUrl}/archive/${rev}.tar.gz`. Gitee uses `${baseUrl}/archive/${rev}?format=.tar.gz`. Also, it seems to require authentication to download public repos
