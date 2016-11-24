From: "rvirding" <rvirding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lfe: 1.1.1 -> 1.2.1
Date: Thu, 24 Nov 2016 00:02:28 +0000
Message-ID: <20666.c262659319@nixpkgs.nixlore.dev>
In-Reply-To: <20666@nixpkgs.nixlore.dev>
References: <20666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20666#issuecomment-262659319
X-GitHub-Login: rvirding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, 1.2.1 now works. There were illegal patterns in the test files which I had not checked. They have been fixed, at least the ones that occurred in the tests. I have updated the tags 1.2.1 and v1.2.1 to point to the new commit in master. The old commit is still there, but now untagged.
