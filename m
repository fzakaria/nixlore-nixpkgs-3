From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to make services wait on network to be up? (and other sequencing problems)
Date: Thu, 17 Mar 2016 12:57:01 +0000
Message-ID: <13944.c197867653@nixpkgs.nixlore.dev>
In-Reply-To: <13944@nixpkgs.nixlore.dev>
References: <13944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13944#issuecomment-197867653
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This article describes network-online.target and explains how to run a service that requires connection to Internet: https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/. I recommend looking at what NetworkManager-wait-online.service does.
