From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl tests fail on one machine but work on another
Date: Sun, 24 Feb 2019 14:43:38 +0000
Message-ID: <55945.c466783072@nixpkgs.nixlore.dev>
In-Reply-To: <55945@nixpkgs.nixlore.dev>
References: <55945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55945#issuecomment-466783072
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstreams often aren't very careful about their test-suites, so they're e.g. sensitive to the machine being overloaded, etc.  There's little NixOS-specific about these, except that we run tests a lot, partially thanks to lots of rebuilds.  Certainly, if NixOS people feel like fixing these upstream, it won't hurt; otherwise we might be collecting lots of open issues that noone really cares about and that usually belong upstream...
