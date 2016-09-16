From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-8.0.1 fails to build
Date: Fri, 16 Sep 2016 15:12:41 +0000
Message-ID: <18665.c247626588@nixpkgs.nixlore.dev>
In-Reply-To: <18665@nixpkgs.nixlore.dev>
References: <18665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18665#issuecomment-247626588
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

29a53017a41ee0390e3b6028aadf303d04103fb7 broke the filterdiff expression which makes the hash differ.
