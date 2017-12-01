From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nat port forwarding ranges
Date: Fri, 01 Dec 2017 21:20:06 +0000
Message-ID: <32212.c348617150@nixpkgs.nixlore.dev>
In-Reply-To: <32212@nixpkgs.nixlore.dev>
References: <32212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32212#issuecomment-348617150
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think punning on the type (int versus record) is a good approach, or should we have some separate place to put ranges?

Sorry, I didn't understand that question. What I'm thinking is that this module could implement the range API like the existing firewall module: [ { from = 8999; to = 9003; } ];
