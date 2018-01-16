From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-hybrid-graphics module: remove
Date: Tue, 16 Jan 2018 11:08:31 +0000
Message-ID: <33915.c357927807@nixpkgs.nixlore.dev>
In-Reply-To: <33915@nixpkgs.nixlore.dev>
References: <33915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33915#issuecomment-357927807
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Is the module itself broken?

I don't know.

Last time it was broken, I was the only one to notice and submit #21227 which was eventually merged with only me having tested it (see also my last comment on the PR). Since there's nobody known to be using it and clearly nobody interested in maintaining it, I think it would be better to remove it rather than keep it around, since keeping around would suggest that it actually works.
