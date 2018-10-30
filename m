From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: Fix #49258
Date: Tue, 30 Oct 2018 10:01:40 +0000
Message-ID: <49312.c434239872@nixpkgs.nixlore.dev>
In-Reply-To: <49312@nixpkgs.nixlore.dev>
References: <49312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49312#issuecomment-434239872
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not to overcomplicate things but iirc there is a `mkMergedOptionModule` which seems apt for this use case, e.g., rewriting an option into another (potentially of a different type) while printing a warning. Does that work here?
