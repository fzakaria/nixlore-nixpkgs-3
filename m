From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Re-implement python-wrapper with buildEnv.
Date: Fri, 16 Aug 2013 13:43:03 +0000
Message-ID: <834.c22766669@nixpkgs.nixlore.dev>
In-Reply-To: <834@nixpkgs.nixlore.dev>
References: <834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/834#issuecomment-22766669
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by impure i mean that you will install pythonFull and at first everything is going to work. until something is added to pythonhome and then its stops working or worse it works differently then when you install it.

i agree with @iElectric here. we should avoid picking up modules automatically from the system.
