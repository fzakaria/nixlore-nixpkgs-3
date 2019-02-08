From: "heronhaye" <heronhaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keybase and kbfs versions are old and do not function
Date: Fri, 08 Feb 2019 16:03:59 +0000
Message-ID: <50999.c461852250@nixpkgs.nixlore.dev>
In-Reply-To: <50999@nixpkgs.nixlore.dev>
References: <50999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50999#issuecomment-461852250
X-GitHub-Login: heronhaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm from the Keybase team. About a month ago we moved the KBFS repo to the client repo at https://github.com/keybase/client/tree/master/go/kbfs, so the code in https://github.com/keybase/kbfs/ is out of date and likely will stop working/fail to build in the future. Please update your build scripts. The latest version is 3.0.0. Sorry about the confusion.
