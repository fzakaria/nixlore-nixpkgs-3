From: "joulaud" <joulaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undocumented / impossible: override go modules
Date: Thu, 14 Jan 2021 11:10:10 +0000
Message-ID: <86349.c760128028@nixpkgs.nixlore.dev>
In-Reply-To: <86349@nixpkgs.nixlore.dev>
References: <86349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86349#issuecomment-760128028
X-GitHub-Login: joulaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with pythonBuildPackage described at https://discourse.nixos.org/t/un-disabling-a-python-package-in-an-overlay/10593 seems similar to me. Perhaps overrideAttrs documentation should be improved to better explain those traps.
