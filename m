From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl is broken
Date: Thu, 31 Mar 2016 14:24:38 +0000
Message-ID: <14341.c203962442@nixpkgs.nixlore.dev>
In-Reply-To: <14341@nixpkgs.nixlore.dev>
References: <14341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14341#issuecomment-203962442
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is being wrapped twice. First, `buildPythonApplication` wraps it, and then it is wrapped again manually.
