From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Tue, 24 Apr 2018 19:09:06 +0000
Message-ID: <39420.c384046179@nixpkgs.nixlore.dev>
In-Reply-To: <39420@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#issuecomment-384046179
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay! And bumping initial heap size might help there?

Apologies for not checking myself, but just making sure: have you checked if these are still needed?

I think AR fixes, and curl fix (why do we set cc/cxx at all?) are needed, but itd be good to know what is/isn't.  I trust they were needed when you wrote them but lots has changed :D.

On mobile, will look through these when at a computer next :).
