From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autorandr: add autorandr an automatic display configuration selector
Date: Thu, 26 Sep 2013 10:35:25 +0000
Message-ID: <1013.c25157769@nixpkgs.nixlore.dev>
In-Reply-To: <1013@nixpkgs.nixlore.dev>
References: <1013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1013#issuecomment-25157769
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's fine either way, but having a variable `useDisper ? false` removes the need to pass `disper = null`.
