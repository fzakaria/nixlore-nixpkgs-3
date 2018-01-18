From: "joncfoo" <joncfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudioWrapper is broken
Date: Thu, 18 Jan 2018 17:05:52 +0000
Message-ID: <33702.c358713290@nixpkgs.nixlore.dev>
In-Reply-To: <33702@nixpkgs.nixlore.dev>
References: <33702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33702#issuecomment-358713290
X-GitHub-Login: joncfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed that adding `propagatedBuildInputs = [ qtbase qtwebkit qtwebchannel ];` to default.nix does indeed allow rstudio to start as expected.
