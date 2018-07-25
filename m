From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-shell: init at 0.0.21
Date: Wed, 25 Jul 2018 22:45:18 +0000
Message-ID: <43802.c407920112@nixpkgs.nixlore.dev>
In-Reply-To: <43802@nixpkgs.nixlore.dev>
References: <43802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43802#issuecomment-407920112
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is probably a sandbox issue. Darwin *should* fail but the sandbox is broken.
