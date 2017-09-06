From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple packages fail to build due to tests using locks
Date: Wed, 06 Sep 2017 16:09:04 +0000
Message-ID: <28974.c327533669@nixpkgs.nixlore.dev>
In-Reply-To: <28974@nixpkgs.nixlore.dev>
References: <28974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28974#issuecomment-327533669
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8 cores only, but might be related if there's some sort of race condition in the test that can deadlock.
