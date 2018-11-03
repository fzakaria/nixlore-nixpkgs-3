From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: refactor and fix test
Date: Sat, 03 Nov 2018 12:17:45 +0000
Message-ID: <49658.c435583433@nixpkgs.nixlore.dev>
In-Reply-To: <49658@nixpkgs.nixlore.dev>
References: <49658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49658#issuecomment-435583433
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin Is that necessary to be able to authenticate with the api, to create a dummy project?

I didn't check if and how gitlab itself does this in their integration tests, but I guess that might be useful upstream, too.
