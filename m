From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sharing data between containers and NixOS Host
Date: Wed, 16 Sep 2015 17:01:18 +0000
Message-ID: <9886.c140804280@nixpkgs.nixlore.dev>
In-Reply-To: <9886@nixpkgs.nixlore.dev>
References: <9886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9886#issuecomment-140804280
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And especially share secrets that should only be visible to root, without copying them to the container rootfs.
