From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about lua ecosystem progress
Date: Thu, 24 Oct 2019 14:53:42 +0000
Message-ID: <56398.c545956724@nixpkgs.nixlore.dev>
In-Reply-To: <56398@nixpkgs.nixlore.dev>
References: <56398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56398#issuecomment-545956724
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lua-torch is no longer maintained (the codebase was migrated to pytorch) and communities have been marked as non-existent. I think removing torch is valid. Doing so would also close #71888.

See https://github.com/torch/torch7#development-status
and final commit https://github.com/torch/torch7/commit/dde9e56fb61eee040d7f3dba2331c6d6c095aee8
