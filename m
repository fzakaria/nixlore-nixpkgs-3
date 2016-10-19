From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_39: fix on darwin
Date: Wed, 19 Oct 2016 16:19:46 +0000
Message-ID: <19674.c254863901@nixpkgs.nixlore.dev>
In-Reply-To: <19674@nixpkgs.nixlore.dev>
References: <19674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19674#issuecomment-254863901
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tracking it down! Disabling during bootstrap makes sense.
