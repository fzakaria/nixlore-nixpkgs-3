From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: Cleanup in case reload fails
Date: Tue, 16 Sep 2014 19:12:47 +0000
Message-ID: <4114.c55797464@nixpkgs.nixlore.dev>
In-Reply-To: <4114@nixpkgs.nixlore.dev>
References: <4114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4114#issuecomment-55797464
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington sorry I deleted the message because I wrongly saw this PR as being merged. Didn't mean to be harsh without any reason.

Maybe OnFailure? Alternatively as you said move `${script}` into its own script, and handle its success in the reload.
