From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtwebkit: fix path for libgdk-x11-2.0, it's in gtk2 apparently
Date: Tue, 30 Apr 2019 10:34:37 +0000
Message-ID: <60420.c487903656@nixpkgs.nixlore.dev>
In-Reply-To: <60420@nixpkgs.nixlore.dev>
References: <60420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60420#issuecomment-487903656
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but am unsure which bits you meant to have disabled.

I meant removing all the bits conditional on `enableGtk2Plugins` being `true`, and making the bits conditional on `enableGtk2Plugins` being `false` always available.

For QtWebkit, I would assume it has a similar flag for not building plug-in support.

> No worries if you don't have time :)

Not at the moment. But there is no hurry.
