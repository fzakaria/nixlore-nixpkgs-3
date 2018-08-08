From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.vlans fails to bring up interfaces at boot (RTNETLINK answers: Network is down)
Date: Wed, 08 Aug 2018 19:59:20 +0000
Message-ID: <28620.c411532848@nixpkgs.nixlore.dev>
In-Reply-To: <28620@nixpkgs.nixlore.dev>
References: <28620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28620#issuecomment-411532848
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Cool, is there an issue tracking that somewhere? How to try it, is it networking.useNetworkd, systemd.network.enable or both?

Shouldn't this issue be reopened? The issue as it's described in the first comment is still true, only harder to reproduce.

Update: I guess it's #10001.
