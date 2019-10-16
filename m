From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vit 2.0.0
Date: Wed, 16 Oct 2019 16:58:37 +0000
Message-ID: <71197.c542796370@nixpkgs.nixlore.dev>
In-Reply-To: <71197@nixpkgs.nixlore.dev>
References: <71197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71197#issuecomment-542796370
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I included `meta.broken = python.isPy2` to indicate that it only supports python 3

you should use `disabled = isPy27` instead
