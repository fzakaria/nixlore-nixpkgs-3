From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add Mezzanine, a Django CMS
Date: Tue, 16 Dec 2014 10:55:39 +0000
Message-ID: <5341.c67142608@nixpkgs.nixlore.dev>
In-Reply-To: <5341@nixpkgs.nixlore.dev>
References: <5341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5341#issuecomment-67142608
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric I guess `nox-review wip --against upstream/master` (or whatever the remote name for upstream is) is the best way to catch all the changes.

@prikhi Running it locally, it looks like your changes break `python27Packages.requests_oauthlib`
