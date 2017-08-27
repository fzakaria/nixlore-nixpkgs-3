From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modified `findInputs` breaks backward compatibility
Date: Sun, 27 Aug 2017 20:09:48 +0000
Message-ID: <28600.c325221281@nixpkgs.nixlore.dev>
In-Reply-To: <28600@nixpkgs.nixlore.dev>
References: <28600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28600#issuecomment-325221281
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`findInputs` is being used by the public therefore it automatically becomes user space, unless ofcourse it's documented as a draft function subject to change, then it's my prerogative to keep tracking the bleeding edge. One *wants* to encourage more projects to build on nixos. Just because it's a small function documented in the public facing manual doesn't mean one can hand wave it away as being internal and therefore may be broken at will. To see how critical this is imagine linux just changed some api and broke nix code. This is a severe violation and I hope it doesn't become an insular-shoot-from-the-hip culture in nix just because everything "we use" is in nixpkgs so be damned with anything else!
