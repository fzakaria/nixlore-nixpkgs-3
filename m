From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Switch to schedutil governor
Date: Thu, 30 Aug 2018 08:37:40 +0000
Message-ID: <42330.c417237765@nixpkgs.nixlore.dev>
In-Reply-To: <42330@nixpkgs.nixlore.dev>
References: <42330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42330#issuecomment-417237765
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, let's enable `schedutil` but not make it the default, and review the default for 19.03 after people have used it for a while.
