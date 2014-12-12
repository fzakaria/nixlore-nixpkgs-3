From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Firefox Sync service
Date: Fri, 12 Dec 2014 21:27:07 +0000
Message-ID: <5301.c66837899@nixpkgs.nixlore.dev>
In-Reply-To: <5301@nixpkgs.nixlore.dev>
References: <5301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5301#issuecomment-66837899
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests would be nice too

Indeed,

For the moment, to run the python tests we would need much more dependencies.

I would like to have NixOS tests too, but to do so without any network requests implies that we have to handle much more services, that I might want to add in the future.  Among which we might have Firefox Account, Persona (Browser ID), An email server, and a mechanized Firefox browser.
