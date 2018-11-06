From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config fails without swap
Date: Tue, 06 Nov 2018 19:23:26 +0000
Message-ID: <49826.c436376596@nixpkgs.nixlore.dev>
In-Reply-To: <49826@nixpkgs.nixlore.dev>
References: <49826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49826#issuecomment-436376596
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this be easily fixed by assuming there are no swap devices if the file cannot be found?

I'd say already assume this, but don't handle it gracefully.
