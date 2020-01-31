From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: allow routes to overlap with other routes
Date: Fri, 31 Jan 2020 12:15:46 +0000
Message-ID: <66689.c580710683@nixpkgs.nixlore.dev>
In-Reply-To: <66689@nixpkgs.nixlore.dev>
References: <66689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66689#issuecomment-580710683
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this a somewhat bigger task, and don't really see a clear consensus yet (how this should be done, and if it should be part of nixpkgs or your network manager)

As soon as we add an "interim solution" option to nixpkgs, people might use it, and then we need to worry about how to these configurations to whatever new solutions, and how it can break in between.
