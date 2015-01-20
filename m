From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow users to specify their own SSH moduli file
Date: Tue, 20 Jan 2015 15:05:23 +0000
Message-ID: <5870.c70667246@nixpkgs.nixlore.dev>
In-Reply-To: <5870@nixpkgs.nixlore.dev>
References: <5870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5870#issuecomment-70667246
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the moduli file produced by OpenSSH is bad, then this should be fixed upstream in OpenSSH, not by us (since most of us are not crypto experts so I'd rather defer to upstream's choices).
