From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc response fix
Date: Sun, 20 Nov 2016 00:35:02 +0000
Message-ID: <20561.c261749796@nixpkgs.nixlore.dev>
In-Reply-To: <20561@nixpkgs.nixlore.dev>
References: <20561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20561#issuecomment-261749796
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually wondering if it wouldn't be better to write a new response file with our added args instead... would avoid this issue and potential too-long-command-line issues.
