From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] consul: 0.9.3 -> 1.3.0
Date: Fri, 19 Oct 2018 19:55:48 +0000
Message-ID: <48714.c431481117@nixpkgs.nixlore.dev>
In-Reply-To: <48714@nixpkgs.nixlore.dev>
References: <48714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48714#issuecomment-431481117
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please have a look at #44192 #41243 and #35602 and check questions raised before regarding `consul`.

`python-consul` has been updated in #43972 at least
Terraform and Vault should be ok / Prometheus too
Maybe `confd` is still going to be broken here but the package needs refreshing anyway...

/cc @nh2 for review
