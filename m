From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Wed, 14 Apr 2021 11:18:35 +0000
Message-ID: <84446.c819441057@nixpkgs.nixlore.dev>
In-Reply-To: <84446@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#issuecomment-819441057
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea! Admittedly it looks a bit overcomplicated for now but
1. It's backwards compatible :heart: 
1. It makes this module future proof so you could add more global options later
2. You could probably remove the migration code after a few releases

regarding 2. I'm thinking whether that should be something that should be done for future modules more often (so nesting the actual sites/... in one more layer). I think it doesn't make usage that much more complicated but allows you to later add global defaults etc.
