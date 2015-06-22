From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig ignoring fonts installed with nix-env
Date: Mon, 22 Jun 2015 10:23:02 +0000
Message-ID: <8318.c114059287@nixpkgs.nixlore.dev>
In-Reply-To: <8318@nixpkgs.nixlore.dev>
References: <8318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8318#issuecomment-114059287
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra yes that should be sufficient. We use absolute paths in our fonts.conf so it won't be a problem.
