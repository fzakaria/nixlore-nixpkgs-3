From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networking support in initrd
Date: Thu, 11 Dec 2014 17:16:35 +0000
Message-ID: <5265.c66653757@nixpkgs.nixlore.dev>
In-Reply-To: <5265@nixpkgs.nixlore.dev>
References: <5265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5265#issuecomment-66653757
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For filesystems there is `requiredForBoot`, the same should be used for networks I think, instead of `stage1`.
