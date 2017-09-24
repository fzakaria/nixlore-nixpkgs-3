From: "akru" <akru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (rustc, cargo): (1.17.0, 0.18.0) -> (1.19.0, 0.20.0)
Date: Sun, 24 Sep 2017 19:09:30 +0000
Message-ID: <28459.c331732152@nixpkgs.nixlore.dev>
In-Reply-To: <28459@nixpkgs.nixlore.dev>
References: <28459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28459#issuecomment-331732152
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datakurre Yup, in my opinion the evil in changed behaviour of cargo from v0.19. In my view helper script based on the assumption that cargo don't update the registry with cached value already exist. But new cargo try to update registry at all. I look forward to resolving this issue with sandbox.
