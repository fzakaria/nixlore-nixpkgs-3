From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indent: fix on darwin
Date: Sun, 21 Aug 2016 15:29:40 +0000
Message-ID: <17881.c241264062@nixpkgs.nixlore.dev>
In-Reply-To: <17881@nixpkgs.nixlore.dev>
References: <17881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17881#issuecomment-241264062
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching that, @joachifm! I also changed the `platform` to `unix`. Is that okay, or should i more specifically single out `linux` and `darwin`?
