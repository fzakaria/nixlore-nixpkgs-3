From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: added release option
Date: Tue, 22 Nov 2016 12:33:32 +0000
Message-ID: <20628.c262229404@nixpkgs.nixlore.dev>
In-Reply-To: <20628@nixpkgs.nixlore.dev>
References: <20628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20628#issuecomment-262229404
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah @viric , was not aware of this being the default. Let me switch this to `enableRelease`  being default `true`, and if set to false, it'll enable debug mode
