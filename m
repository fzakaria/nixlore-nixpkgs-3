From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix the mime database generation
Date: Thu, 17 Dec 2015 12:16:34 +0000
Message-ID: <11785.c165437887@nixpkgs.nixlore.dev>
In-Reply-To: <11785@nixpkgs.nixlore.dev>
References: <11785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11785#issuecomment-165437887
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat looks good to me? `share/mime` has to be writable, not `share/mime/packages`, right?
