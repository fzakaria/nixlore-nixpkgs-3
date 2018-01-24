From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while building Sage
Date: Wed, 24 Jan 2018 14:50:17 +0000
Message-ID: <31714.c360158826@nixpkgs.nixlore.dev>
In-Reply-To: <31714@nixpkgs.nixlore.dev>
References: <31714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31714#issuecomment-360158826
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated to 8.1 and hopefully fixed the issue. I'm still not quite sure why it worked fine for me the whole time: I thought `nix-build --option build-use-sandbox true` was supposed to get rid of "well works for me" problems.

Anyways, could you test https://github.com/timokau/nixpkgs/tree/sage-fix-shebangs @siddharthist?
