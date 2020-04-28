From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change the order of locale archive search path
Date: Tue, 28 Apr 2020 04:49:31 +0000
Message-ID: <85823.c620378762@nixpkgs.nixlore.dev>
In-Reply-To: <85823@nixpkgs.nixlore.dev>
References: <85823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85823#issuecomment-620378762
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah - since locale-archive is impurely loaded, I wouldn't expect any reproducibility unless you set the LOCALE_ARCHIVE variable. We do a similar things with libGL.
