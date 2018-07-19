From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [WIP] find Haskell dependencies during evaluation rather than at run-time
Date: Thu, 19 Jul 2018 15:10:18 +0000
Message-ID: <43804.r138719277@nixpkgs.nixlore.dev>
In-Reply-To: <43804@nixpkgs.nixlore.dev>
References: <43804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43804#pullrequestreview-138719277
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`generic-builder-static` may not be a great name as people may mistakes this being about static linking.

Perhaps the name could reflect more that this is about the dependencies?
