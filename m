From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xarchiver fails to open a zip file due to missing binary `zipinfo`
Date: Tue, 13 Feb 2018 16:57:17 +0000
Message-ID: <34933.c365330930@nixpkgs.nixlore.dev>
In-Reply-To: <34933@nixpkgs.nixlore.dev>
References: <34933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34933#issuecomment-365330930
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"unzip" should provide zipinfo. We will need to wrap unzip into xarchiver for this to get fixed.
