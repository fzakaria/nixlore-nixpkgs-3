From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: only try to remove non-overlayfs dirs
Date: Fri, 15 Apr 2016 14:05:16 +0000
Message-ID: <14720.c210475731@nixpkgs.nixlore.dev>
In-Reply-To: <14720@nixpkgs.nixlore.dev>
References: <14720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14720#issuecomment-210475731
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. Bw I just tried and `rmdir` works perfectly in the overlay. I will keep debugging.
