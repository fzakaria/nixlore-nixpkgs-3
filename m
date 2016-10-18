From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl fails to find x11 keyboard definitions
Date: Tue, 18 Oct 2016 14:14:11 +0000
Message-ID: <19629.c254520387@nixpkgs.nixlore.dev>
In-Reply-To: <19629@nixpkgs.nixlore.dev>
References: <19629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19629#issuecomment-254520387
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so reverting that commit fixes my issue (that my version of [this](https://gist.github.com/binarin/380eda7b08a1c230abbc186887fc5823) wasn't working), but I don't know whether it's relevant to you. I still get the same outputs for those commands.
