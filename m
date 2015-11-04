From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATLAS build fail on darwin
Date: Wed, 04 Nov 2015 15:57:41 +0000
Message-ID: <10808.c153772885@nixpkgs.nixlore.dev>
In-Reply-To: <10808@nixpkgs.nixlore.dev>
References: <10808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10808#issuecomment-153772885
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has no platforms set. We might put in some list where it works sensibly (the two Linux platforms?), or perhaps better set `broken = true;` to express it shan't be supported?
