From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add plugins
Date: Sun, 12 Oct 2014 16:10:00 +0000
Message-ID: <4499.c58807020@nixpkgs.nixlore.dev>
In-Reply-To: <4499@nixpkgs.nixlore.dev>
References: <4499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4499#issuecomment-58807020
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga: Ah, I didn't see the comment about tool. Thanks for the explanation.

Btw, I've been wanting to get rid of the "path" argument, or at least make it optional, because all plugins just install to a path made up of their name anyway. So currently "path" just duplicates plugin name.
