From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add Prometheus 2 service in parallel with 1.x version (continuation)
Date: Mon, 08 Apr 2019 13:28:31 +0000
Message-ID: <58255.c480831503@nixpkgs.nixlore.dev>
In-Reply-To: <58255@nixpkgs.nixlore.dev>
References: <58255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58255#issuecomment-480831503
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbgi I just pushed a commit which registers the `prometheus2` test. So now we should be able to instruct:

@GrahamcOfBorg test prometheus prometheus2
