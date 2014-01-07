From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prefix for node packages
Date: Tue, 07 Jan 2014 17:59:01 +0000
Message-ID: <1471.c31761583@nixpkgs.nixlore.dev>
In-Reply-To: <1471@nixpkgs.nixlore.dev>
References: <1471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1471#issuecomment-31761583
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess given 2f11bc4 this is now inevitable. I'll modify `npm2nix` to add a marker if a package contains any binaries and use that to determine if packages should get the `node-` prefix then add back the `recurseIntoAttrs`
