From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meltdown and Spectre patches for NixOS
Date: Mon, 29 Jan 2018 19:34:32 +0000
Message-ID: <33414.c361360230@nixpkgs.nixlore.dev>
In-Reply-To: <33414@nixpkgs.nixlore.dev>
References: <33414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33414#issuecomment-361360230
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reverted the intel microcode update because Intel recommends to stop deployment of the updated microcode as it introduces unexpected system behaviour on many platforms.

See https://security-center.intel.com/advisory.aspx?intelid=INTEL-SA-00088&languageid=en-fr.
