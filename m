From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate service: allow customisation
Date: Tue, 17 Jun 2014 19:39:04 +0000
Message-ID: <2963.c46354892@nixpkgs.nixlore.dev>
In-Reply-To: <2963@nixpkgs.nixlore.dev>
References: <2963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2963#issuecomment-46354892
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, too many options, or ways to do the same thing, can be confusing.

There are already modules that take the mixed approach. services.lighttpd.configText, if specified, replaces the (otherwise) generated configuration.

Just for the record, I don't mind if we have some modules with detailed options and some with "extraFlags" (or both in the same module).
