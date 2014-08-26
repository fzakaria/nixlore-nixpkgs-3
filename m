From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] S6
Date: Tue, 26 Aug 2014 00:21:46 +0000
Message-ID: <3725.c53357127@nixpkgs.nixlore.dev>
In-Reply-To: <3725@nixpkgs.nixlore.dev>
References: <3725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3725#issuecomment-53357127
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with supervisord. At a glance, I'd say s6 would likely use less memory, but has fewer features such as xml-rpc control or even restart strategies (s6 has two: either don't restart, or restart every 10 seconds).
