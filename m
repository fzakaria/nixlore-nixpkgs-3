From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Prometheus: upgrade configuration module to use the 2.x package
Date: Sun, 04 Nov 2018 01:04:00 +0000
Message-ID: <46069.c435633292@nixpkgs.nixlore.dev>
In-Reply-To: <46069@nixpkgs.nixlore.dev>
References: <46069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46069#issuecomment-435633292
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How will we continue here? I just ran into this as I read the docs and wanted to setup a new Prometheus instance.

The least invasive thing that we should do is introduce a prometheus2 module (only for prometheus, not the exporters?) that will be available in the next release. Optionally use stateVersion to support a transition between v1 & v2?
