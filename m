From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.4 -> 0.9.5
Date: Fri, 31 Mar 2017 19:48:00 +0000
Message-ID: <24131.c290812316@nixpkgs.nixlore.dev>
In-Reply-To: <24131@nixpkgs.nixlore.dev>
References: <24131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24131#issuecomment-290812316
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin This is now working calling twisted directly in module, but daemon standalone mode still has the PYTHONPATH inheritance issue.  (should be fixed globally in makeWrapper?)
