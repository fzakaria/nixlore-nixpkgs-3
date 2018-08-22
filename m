From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: restructure driver selection to be more architecture-neutral
Date: Wed, 22 Aug 2018 19:56:18 +0000
Message-ID: <45474.c415159154@nixpkgs.nixlore.dev>
In-Reply-To: <45474@nixpkgs.nixlore.dev>
References: <45474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45474#issuecomment-415159154
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see this very readable.

What you could do is just a separate case for x86 and then an else case which just adds the safest option (which is presumably only `virgl`).
