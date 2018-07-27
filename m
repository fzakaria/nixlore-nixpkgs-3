From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Fri, 27 Jul 2018 00:46:43 +0000
Message-ID: <40399.c408277754@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-408277754
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes OK let's get this in.

* I will fix the log file/journal thing that @tazjin noted.

* Making integrations more extensible should be a future PR. For this PR I just want to have the integrations which are available in the dd-agent v5 NixOS module.

* With `integrations-core.nix` I wanted to make a Python package set with DataDog integrations layered on top. Does this look right, or is there a simpler way to do it?
