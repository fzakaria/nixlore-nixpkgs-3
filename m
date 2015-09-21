From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iops: init at 0.1
Date: Mon, 21 Sep 2015 10:17:24 +0000
Message-ID: <9967.c141933409@nixpkgs.nixlore.dev>
In-Reply-To: <9967@nixpkgs.nixlore.dev>
References: <9967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9967#issuecomment-141933409
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak there's no cache when dealing with raw device blocks, again, unless there's some particular kernel module (I'm not aware of any).
