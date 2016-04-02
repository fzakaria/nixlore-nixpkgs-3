From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] Force no undefined symbols in shared libraries by default
Date: Sat, 02 Apr 2016 08:07:13 +0000
Message-ID: <14379.c204670529@nixpkgs.nixlore.dev>
In-Reply-To: <14379@nixpkgs.nixlore.dev>
References: <14379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14379#issuecomment-204670529
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, apart from bootstrap tools update and disabling this for some packages it hasn't caused any problems and I was able to build a large part of my current configuration. However I don't understand why doesn't this catch the wxGTK bug; this should be its primary use case so if it doesn't work we don't have any gain.
