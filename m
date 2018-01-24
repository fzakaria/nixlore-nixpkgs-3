From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while building Sage
Date: Wed, 24 Jan 2018 22:03:40 +0000
Message-ID: <31714.c360289057@nixpkgs.nixlore.dev>
In-Reply-To: <31714@nixpkgs.nixlore.dev>
References: <31714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31714#issuecomment-360289057
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a different error now! 🎆 https://gist.github.com/siddharthist/ab4bcf08e472903ec5c024775bc01e71

For completeness, here's what I did:
```bash
git fetch --all && 
  git reset --hard timokau/sage-fix-shebangs && 
  nix-build --option build-use-sandbox true -A sage . &> sage.log
```
