From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes control-plane-online won't start... again
Date: Thu, 02 May 2019 16:31:18 +0000
Message-ID: <60687.c488741424@nixpkgs.nixlore.dev>
In-Reply-To: <60687@nixpkgs.nixlore.dev>
References: <60687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60687#issuecomment-488741424
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@calbrecht I feel like the two `wantedBy`s in `kube-control-plane-online.{service,target}` should both be `requiredBy` -- then the test would have caught this, right?
