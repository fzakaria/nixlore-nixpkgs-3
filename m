From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: expose compilation option to enable postgres support
Date: Sun, 03 Feb 2019 03:07:34 +0000
Message-ID: <54593.c460018928@nixpkgs.nixlore.dev>
In-Reply-To: <54593@nixpkgs.nixlore.dev>
References: <54593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54593#issuecomment-460018928
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Yes... there are some annoyances with freeswitch.  It works if you supply a configuration with appropriate values for log dirs, pid files, etc..  I'd like to slowly chip away at some of these issues, but only have limited time (and I'm not using freeswitch on NixOS, and have no use for a NixOS service module at this time).
