From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: integrate a new CoreFoundation
Date: Wed, 10 Oct 2018 12:50:19 +0000
Message-ID: <46704.c428558751@nixpkgs.nixlore.dev>
In-Reply-To: <46704@nixpkgs.nixlore.dev>
References: <46704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46704#issuecomment-428558751
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen it but haven't done anything about it. If absolutely necessary, we could probably manually resurrect the shitty `*FSRef` stuff by manually transplanting and adjusting the code from the old CF releases into the new swift one, but I'd really prefer not to if we can avoid it. Apple doesn't want to support it, and I certainly don't if they don't 😄
