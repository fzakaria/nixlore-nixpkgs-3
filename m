From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbor: init at 1.0.0
Date: Fri, 04 Jan 2019 13:13:39 +0000
Message-ID: <53402.c451440064@nixpkgs.nixlore.dev>
In-Reply-To: <53402@nixpkgs.nixlore.dev>
References: <53402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53402#issuecomment-451440064
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27: Thanks for your fast response! I've updated the PR and disabled the tests. After switching to the [upstream source](https://github.com/brianolson/cbor_py) I realized that four unit tests are broken, which was already [reported](https://github.com/brianolson/cbor_py/issues/6).
