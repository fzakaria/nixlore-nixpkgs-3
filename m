From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source-han-{sans,serif,mono}: {update,refactor,init}
Date: Tue, 11 Feb 2020 20:41:28 +0000
Message-ID: <79776.c584841118@nixpkgs.nixlore.dev>
In-Reply-To: <79776@nixpkgs.nixlore.dev>
References: <79776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79776#issuecomment-584841118
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use `stdenvNoCC` to cut down on extraneous rebuilds.

@GrahamcOfBorg build source-han-sans source-han-serif source-han-mono
