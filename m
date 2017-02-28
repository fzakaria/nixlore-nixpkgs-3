From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security-wrappers: default owner/group
Date: Tue, 28 Feb 2017 18:50:26 +0000
Message-ID: <23217.c283127987@nixpkgs.nixlore.dev>
In-Reply-To: <23217@nixpkgs.nixlore.dev>
References: <23217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23217#issuecomment-283127987
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixmatus I don't think you have to do anything unless you have thoughts about it, nothing is broken because if this AFAIK.

The reason I wanted to convert the wrappers to a submodule is to improve the error messages (it's currently pretty hard to debug an invalid wrapper). I can implement the current behaviour, just want to make sure it's what we want.
