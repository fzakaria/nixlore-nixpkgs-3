From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages broken in master
Date: Wed, 02 Aug 2017 21:52:01 +0000
Message-ID: <27873.c319809418@nixpkgs.nixlore.dev>
In-Reply-To: <27873@nixpkgs.nixlore.dev>
References: <27873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27873#issuecomment-319809418
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bet it has to do with the findInputs so probably ea7d13cf1acc60999a442b46b279460928165140 is causing it.

/cc @Ericson2314
