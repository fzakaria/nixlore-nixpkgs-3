From: "xantoz" <xantoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt512: patch qtwebengine against CVE-2019-5786
Date: Wed, 13 Mar 2019 13:12:42 +0000
Message-ID: <57526.c472415896@nixpkgs.nixlore.dev>
In-Reply-To: <57526@nixpkgs.nixlore.dev>
References: <57526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57526#issuecomment-472415896
X-GitHub-Login: xantoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir I have checked against 5.11, and the patch does not apply. I haven't been able to find file_reader_loader.cc in there to start with. So backporting this patch to 5.11 and older will take some extra detective work.

With that in mind, I went ahead with only patching 5.12.
