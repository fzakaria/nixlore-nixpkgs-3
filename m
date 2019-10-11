From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.prepend fails to find file
Date: Fri, 11 Oct 2019 02:26:47 +0000
Message-ID: <70810.c540872640@nixpkgs.nixlore.dev>
In-Reply-To: <70810@nixpkgs.nixlore.dev>
References: <70810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70810#issuecomment-540872640
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to solve it by doing ${pathtofile} I think it would help if more examples explained this. but not really a bug.
