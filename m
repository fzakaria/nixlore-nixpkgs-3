From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document release process for NixOS
Date: Mon, 28 Mar 2016 10:33:24 +0000
Message-ID: <4442.c202335472@nixpkgs.nixlore.dev>
In-Reply-To: <4442@nixpkgs.nixlore.dev>
References: <4442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4442#issuecomment-202335472
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improvement for next release: use `16.09-beta` for version name until the final release.

The downside is, folks have to change the channel first for the beta, then for the final release. (currently @edolstra just renamed the channel which gives some unfortunate consequences and inconsistencies).
