From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.99.3.2 -> 0.99.4
Date: Mon, 20 May 2019 10:27:16 +0000
Message-ID: <61721.c493929099@nixpkgs.nixlore.dev>
In-Reply-To: <61721@nixpkgs.nixlore.dev>
References: <61721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61721#issuecomment-493929099
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, we can continue jumping some version that don't include a security issues.
That means `0.99.4` would not go into 19.03 but `0.99.4.1` might need to be backported, thus jumping 0.99.4.
