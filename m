From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoapods: 1.6.2 -> 1.7.1
Date: Wed, 22 May 2019 23:40:27 +0000
Message-ID: <61906.c495013826@nixpkgs.nixlore.dev>
In-Reply-To: <61906@nixpkgs.nixlore.dev>
References: <61906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61906#issuecomment-495013826
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking! I suspect you can't get much further than checking version though as even just installing Pods relies on Xcode (cocoapods loads Xcode's private frameworks to write out project files for some harebrained reason).
