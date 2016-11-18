From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugseverywhere: Fix to contain libbe
Date: Fri, 18 Nov 2016 10:49:39 +0000
Message-ID: <20517.c261503444@nixpkgs.nixlore.dev>
In-Reply-To: <20517@nixpkgs.nixlore.dev>
References: <20517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20517#issuecomment-261503444
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, some issues have been fixed.

Though, the `setup.py` seems not to be executed in the build/install phase, though is required to generate the `_version.py` file, which is a runtime dependency of the project, as it seems (see https://github.com/aaiyer/bugseverywhere/issues/1#issuecomment-261502644).
