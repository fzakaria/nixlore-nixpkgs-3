From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Optionalize more kernel features
Date: Tue, 04 Oct 2016 18:54:03 +0000
Message-ID: <19194.c251479250@nixpkgs.nixlore.dev>
In-Reply-To: <19194@nixpkgs.nixlore.dev>
References: <19194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19194#issuecomment-251479250
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're going to add `?` to (nearly) every kernel option, we may as well either a) disable the check that options are used, and remove all the `?`; or b) add an option to disable that check for people who want to override the default config.
