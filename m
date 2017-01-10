From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compress-man-pages.sh broken by recent changes in 'master'
Date: Tue, 10 Jan 2017 18:02:54 +0000
Message-ID: <21777.c271650031@nixpkgs.nixlore.dev>
In-Reply-To: <21777@nixpkgs.nixlore.dev>
References: <21777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21777#issuecomment-271650031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There aren't many of those, right?  We could just do `dontGzipMan = true;` as a quick work-around in this case.
