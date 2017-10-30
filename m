From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix gitlab
Date: Mon, 30 Oct 2017 11:48:19 +0000
Message-ID: <30939.c340421166@nixpkgs.nixlore.dev>
In-Reply-To: <30939@nixpkgs.nixlore.dev>
References: <30939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30939#issuecomment-340421166
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried making the test work again a few times, but currently gitlab is doing too much I/O for 9pfs to cope, I'd be really happy if someone fixes that but I can't see us blocking a merge on that..
