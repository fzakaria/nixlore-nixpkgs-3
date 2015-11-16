From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission service: `mkdir -p` and `chmod` the download and incomplete dirs provided by users
Date: Mon, 16 Nov 2015 11:55:52 +0000
Message-ID: <10158.c157007877@nixpkgs.nixlore.dev>
In-Reply-To: <10158@nixpkgs.nixlore.dev>
References: <10158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10158#issuecomment-157007877
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the record. I'm a bit unsure whether I like the idea that transmission should be able to create directories outside of /var/lib/transmission ($HOME). I guess there are good arguments both for and against it. But if a working patch is sent, I can merge.
