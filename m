From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container private networking broken with hostBridge enabled
Date: Fri, 04 Jan 2019 21:11:39 +0000
Message-ID: <52417.c451569682@nixpkgs.nixlore.dev>
In-Reply-To: <52417@nixpkgs.nixlore.dev>
References: <52417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52417#issuecomment-451569682
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope someone can look at this soon, it really bites me! I don't understand it well enough now to look myself.

What might be a workaround in the mean time? Should I specify the `hostAddress` and `localAddress` by hand for each container, and then deal with adding them to a bridge separately on the host?
