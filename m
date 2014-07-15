From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] finalterm: New package
Date: Tue, 15 Jul 2014 12:50:17 +0000
Message-ID: <3263.c49026455@nixpkgs.nixlore.dev>
In-Reply-To: <3263@nixpkgs.nixlore.dev>
References: <3263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3263#issuecomment-49026455
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debug messages seem intended, as cmake prints `-DCMAKE_BUILD_TYPE=Release`. The packaging looks good to me.

The package itself doesn't look much interesting to me, but that's irrelevant. BTW, I wondered why it hanged on my first command I tried (`ls`), and it was because of some random file with invalid encoding in the directory. Also, it doesn't understand when a name contains a space...
