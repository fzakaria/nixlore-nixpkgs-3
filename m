From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-initrd: store all files with root as owner
Date: Tue, 12 Jan 2016 13:33:37 +0000
Message-ID: <11998.c170912862@nixpkgs.nixlore.dev>
In-Reply-To: <11998@nixpkgs.nixlore.dev>
References: <11998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11998#issuecomment-170912862
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good from the bitwise-reproducibility-point-of-view too, because I've noticed you get different results based on the UID of the build user that executed it.
