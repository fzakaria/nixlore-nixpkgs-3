From: "RCoeurjoly" <RCoeurjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextpnr-openxc7: init at 1.0.0
Date: Mon, 28 Dec 2026 19:21:40 +0000
Message-ID: <602435.c8161600834@nixpkgs.nixlore.dev>
In-Reply-To: <602435@nixpkgs.nixlore.dev>
References: <602435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602435#issuecomment-8161600834
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nextpnr maintainers: Fiona says the risk of this breaking on nextpnr updates is low. Would you be willing to ping her as maintainer of this package, in case things break?

I don't understand. openXC7/nextpnr is a fork of nextpnr, so the risk of this breaking on nextpnr updates is for maintainers of openXC7/nextpnr to deal with, not us, maintainers of nextpnr-openxc7 in nixpkgs. So I don't understand what pinging is needed. nextpnr-openxc7 can break, and nextpnr can break, but they are separate things.
