From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idea: fix problems with openjdk8
Date: Tue, 21 Jun 2016 09:11:00 +0000
Message-ID: <12568.c227383936@nixpkgs.nixlore.dev>
In-Reply-To: <12568@nixpkgs.nixlore.dev>
References: <12568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12568#issuecomment-227383936
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datakurre Well I also remember being able to override the jdk. At any rate it isn't working now so I pushed a fix in e945646be3a045948801ff7262bec11a7b9315b3 which should work with `.override`
