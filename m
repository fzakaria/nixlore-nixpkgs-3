From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add system.unsafeOverrides to quick replace system dependencies
Date: Fri, 06 Jun 2014 16:10:32 +0000
Message-ID: <2837.c45354602@nixpkgs.nixlore.dev>
In-Reply-To: <2837@nixpkgs.nixlore.dev>
References: <2837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2837#issuecomment-45354602
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Impure has a specific meaning that doesn't apply here. Assuming the system derivation and the old/new derivation are pure this will always output the same result (which may indeed be a broken result)
