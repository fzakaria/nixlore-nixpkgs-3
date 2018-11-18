From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: remove unused build inputs, drop wrapper
Date: Sun, 18 Nov 2018 14:59:18 +0000
Message-ID: <47724.c439699117@nixpkgs.nixlore.dev>
In-Reply-To: <47724@nixpkgs.nixlore.dev>
References: <47724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47724#issuecomment-439699117
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to admit that I'm not 100% on your side with this one, but we can leave this as it is. The assumption that users of `st` also have `dmenu` in their environment may be true, but is imho against the whole idea of determinism.
Perhaps we should have another look after the next version bump.
