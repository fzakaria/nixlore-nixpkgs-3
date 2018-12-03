From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell: unbreak mythes build, due transient dependencies
Date: Mon, 03 Dec 2018 21:09:44 +0000
Message-ID: <51454.c443871121@nixpkgs.nixlore.dev>
In-Reply-To: <51454@nixpkgs.nixlore.dev>
References: <51454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51454#issuecomment-443871121
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: #51297

I'm not sure this is the proper fix. See my comment in the issue.
To be clearer: it would fix `mythes` but we could still see the same issue with another package depending on hunspell.
