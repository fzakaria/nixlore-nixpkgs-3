From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-gyp: fix darwin build without xcode
Date: Fri, 06 Jan 2017 20:18:35 +0000
Message-ID: <21274.c270995880@nixpkgs.nixlore.dev>
In-Reply-To: <21274@nixpkgs.nixlore.dev>
References: <21274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21274#issuecomment-270995880
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 could you check my branch here: https://github.com/retrry/nixpkgs/tree/fix-gyp-darwin? It has one commit https://github.com/retrry/nixpkgs/commit/cd5955db68615f48e3b1feb6fa59f650ff574bcc. With it everything compiles on my machine, which doesn't have xcode installed. Maybe add that commit to your pull request and that would be enough?
