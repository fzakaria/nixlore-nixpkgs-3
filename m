From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remove need for Gemfile
Date: Wed, 17 Feb 2016 02:30:16 +0000
Message-ID: <12818.c184981883@nixpkgs.nixlore.dev>
In-Reply-To: <12818@nixpkgs.nixlore.dev>
References: <12818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12818#issuecomment-184981883
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manveru An alternative has crossed my mind, but I don't know when I'll have time to give it more thought: generate the `Gemfile{,.lock}` from the nix expression. That would at least allow us to elide those two arguments, trimming things down a bit.
