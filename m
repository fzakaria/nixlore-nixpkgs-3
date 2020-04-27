From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdagent: fixing 90s timeout on shutdown
Date: Mon, 27 Apr 2020 07:55:23 +0000
Message-ID: <85853.c619802883@nixpkgs.nixlore.dev>
In-Reply-To: <85853@nixpkgs.nixlore.dev>
References: <85853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85853#issuecomment-619802883
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien @Mic92 @jonringer 

Since the original provided patches can't patch the stable version used because some alterations have been meanwhile made upstream, I think it's best again to revert to our own patch file.
