From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add retroarchMaster package
Date: Thu, 04 Sep 2014 09:43:20 +0000
Message-ID: <3932.c54442052@nixpkgs.nixlore.dev>
In-Reply-To: <3932@nixpkgs.nixlore.dev>
References: <3932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3932#issuecomment-54442052
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra RetroArch has not released an official tarball for Linux in over a year, but their git has improved significantly in that time, and is their recommended way of playing RetroArch.

I agree that the old one is not really needed, now. I'll remove it and make this the default.

@edwtjo has made a retroarch wrapper at #3800 and that sets master to be the default, so I'll remove it after that hits master
