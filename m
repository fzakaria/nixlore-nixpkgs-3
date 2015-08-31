From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accelio: fix i686-linux build
Date: Mon, 31 Aug 2015 08:06:37 +0000
Message-ID: <9570.c136296056@nixpkgs.nixlore.dev>
In-Reply-To: <9570@nixpkgs.nixlore.dev>
References: <9570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9570#issuecomment-136296056
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beware that `%llu` may break the x64 version. The correct format for size_t is `%zu`.
