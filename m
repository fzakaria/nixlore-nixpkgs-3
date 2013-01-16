From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added jbig2enc.
Date: Wed, 16 Jan 2013 11:17:18 +0000
Message-ID: <265.c12314150@nixpkgs.nixlore.dev>
In-Reply-To: <265@nixpkgs.nixlore.dev>
References: <265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265#issuecomment-12314150
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is.  What is the right place?

pkgs/tools/compression maybe?

I put it there and also removed the libtool dependency (that was a leftover from when I was not sure why rpaths were wrong).

Can you please take another look?
