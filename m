From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed: add development version
Date: Mon, 15 Dec 2014 13:11:21 +0000
Message-ID: <5342.c66991821@nixpkgs.nixlore.dev>
In-Reply-To: <5342@nixpkgs.nixlore.dev>
References: <5342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5342#issuecomment-66991821
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is Nixpkgs policy not to include prerelease/development versions unless there is a really good reason (like upstream not make stable releases anymore). Is that the case here?

Also, `dev` is not a valid version string (versions have to start with a digit).
