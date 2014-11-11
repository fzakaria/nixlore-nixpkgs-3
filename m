From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable CONFIG_RTC_SYSTOHC
Date: Tue, 11 Nov 2014 12:57:49 +0000
Message-ID: <4939.c62543077@nixpkgs.nixlore.dev>
In-Reply-To: <4939@nixpkgs.nixlore.dev>
References: <4939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4939#issuecomment-62543077
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we already update the hardware clock during shutdown, which should be enough unless the system crashes.
