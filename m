From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget service: create service module - backport to 16.03
Date: Mon, 28 Mar 2016 16:46:23 +0000
Message-ID: <14262.c202480225@nixpkgs.nixlore.dev>
In-Reply-To: <14262@nixpkgs.nixlore.dev>
References: <14262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14262#issuecomment-202480225
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One alternative to copying into the homedir is to copy the configuration file into a volatile location, like `RuntimeDirectory`, but seeing as this runs under a non-login user anyway, it hardly makes a difference.
