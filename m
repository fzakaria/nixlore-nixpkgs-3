From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mark long-failing packages broken for 18.09
Date: Thu, 13 Sep 2018 10:33:40 +0000
Message-ID: <46385.c420961335@nixpkgs.nixlore.dev>
In-Reply-To: <46385@nixpkgs.nixlore.dev>
References: <46385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46385#issuecomment-420961335
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qt56.qtwebengine`: not worth fixing as it is not used anywhere in nixpkgs (the last package depending on it was `leo-editor`, updated to qt511 in #46589). cc maintainer @matthewbauer 

btw I think we should get rid of qt56 altogether...
