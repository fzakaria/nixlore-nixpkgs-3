From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchutils: various fixes
Date: Sun, 06 Jan 2019 13:40:51 +0000
Message-ID: <53449.c451742512@nixpkgs.nixlore.dev>
In-Reply-To: <53449@nixpkgs.nixlore.dev>
References: <53449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53449#issuecomment-451742512
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, ATM it's probably not worth it to change all the hashes in nixpkgs (I haven't looked at their changes though).  Over longer term it might be best to split the version we use for `fetchpatch` and be careful about that one's update, while changing the other one rather freely.
