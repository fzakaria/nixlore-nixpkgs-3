From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove patches from mainline mutt
Date: Fri, 08 Jul 2016 19:57:17 +0000
Message-ID: <16802.c231457318@nixpkgs.nixlore.dev>
In-Reply-To: <16802@nixpkgs.nixlore.dev>
References: <16802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16802#issuecomment-231457318
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer it [seems](https://dev.mutt.org/hg/mutt/rev/8ad6090903db) the sidebar patch may be integrated to mainline mutt. If so, we can eliminate the patch and directly upgrade mutt. I am not sure if that is the case, and will wait until they have a release note.
