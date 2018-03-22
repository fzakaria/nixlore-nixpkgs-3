From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang: Build error caused by unrelated changes to `buildRubyGem`
Date: Thu, 22 Mar 2018 21:28:02 +0000
Message-ID: <36853.c375463442@nixpkgs.nixlore.dev>
In-Reply-To: <36853@nixpkgs.nixlore.dev>
References: <36853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36853#issuecomment-375463442
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To see if this fixes things you need to do so on a builder that fails as-is.  Yours shouldn't, mine doesn't, etc.-- right now anything that convinces Nix to build (on your builder) is enough to fix it.

Does your proposed change help a broken builder? If so that'd be great!
