From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of chromium-source
Date: Fri, 12 Feb 2016 18:18:34 +0000
Message-ID: <12794.c183437730@nixpkgs.nixlore.dev>
In-Reply-To: <12794@nixpkgs.nixlore.dev>
References: <12794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12794#issuecomment-183437730
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to have QtWebEngine which uses chromium

I don't think you can re-use `chromium-source` for this, as Qt uses a rather heavily modified version of the source.
