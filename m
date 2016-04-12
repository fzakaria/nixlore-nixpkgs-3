From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any local users can talk to locally running X server by default
Date: Tue, 12 Apr 2016 16:32:11 +0000
Message-ID: <14623.c208993837@nixpkgs.nixlore.dev>
In-Reply-To: <14623@nixpkgs.nixlore.dev>
References: <14623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14623#issuecomment-208993837
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, amazing nobody has spotted this before. The `-ac` flag has been present ever since 8532f2be8e7d46485feeef730496a29c1960ae2d (when it at least had a comment about being bad idea...).
