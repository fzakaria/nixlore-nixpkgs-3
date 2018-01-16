From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-small: Don't attempt to access "dbus.libs", etc., don't exist
Date: Tue, 16 Jan 2018 18:11:22 +0000
Message-ID: <33811.c358053966@nixpkgs.nixlore.dev>
In-Reply-To: <33811@nixpkgs.nixlore.dev>
References: <33811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33811#issuecomment-358053966
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually maybe we should remove this file entirely.  Looks like nothing uses it, which explains how this wasn't fixed already.

As it is, causes hydra evaluation error which isn't a huge deal but annoying since it's no longer easy to spot if I broke evaluation or if its just the "expected" set of evaluation errors.
