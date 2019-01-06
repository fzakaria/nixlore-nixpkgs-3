From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchutils: various fixes
Date: Sun, 06 Jan 2019 16:01:57 +0000
Message-ID: <53449.c451752816@nixpkgs.nixlore.dev>
In-Reply-To: <53449@nixpkgs.nixlore.dev>
References: <53449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53449#issuecomment-451752816
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I agree that even for `fetchpatch` we should at least patch [this CVE](http://git.savannah.gnu.org/cgit/patch.git/commit/?id=123eaff0d5d1aebe128295959435b9ca5909c26d); another option there would be full update with that content-changing patch reverted.
