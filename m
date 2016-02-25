From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Glibc to 2.23
Date: Thu, 25 Feb 2016 11:25:10 +0000
Message-ID: <13104.c188739509@nixpkgs.nixlore.dev>
In-Reply-To: <13104@nixpkgs.nixlore.dev>
References: <13104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13104#issuecomment-188739509
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, most of it looks pretty simple (some errors about `isnan` not being found, probably due to some increased header strictness).
