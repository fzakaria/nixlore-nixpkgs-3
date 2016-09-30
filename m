From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnap service: fix multiple simultaneous archives with a single key
Date: Fri, 30 Sep 2016 12:08:09 +0000
Message-ID: <19089.c250728549@nixpkgs.nixlore.dev>
In-Reply-To: <19089@nixpkgs.nixlore.dev>
References: <19089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19089#issuecomment-250728549
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this isn't backported, is there a way we can communicate to users that multiple cache dirs on the same key may cause backups to fail?
