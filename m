From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Zotero: Fix to use patchelf instead of FHS Env.
Date: Wed, 13 Mar 2019 14:06:52 +0000
Message-ID: <56809.c472435917@nixpkgs.nixlore.dev>
In-Reply-To: <56809@nixpkgs.nixlore.dev>
References: <56809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56809#issuecomment-472435917
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this great patch!

I tested this:
- 19.03: builds
- 18.09: builds and runs (from command line)

I encountered one issue, though:  The desktop item which is copied from the upstream source does not work.  It does not start (the exec entry is trying to be clever), and the icon is also missing (which could be a kde issue on my setup, though)
