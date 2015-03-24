From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.httpd: Improve virtualHosts and subservices.
Date: Tue, 24 Mar 2015 09:03:01 +0000
Message-ID: <6960.c85410305@nixpkgs.nixlore.dev>
In-Reply-To: <6960@nixpkgs.nixlore.dev>
References: <6960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6960#issuecomment-85410305
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why should we get rid of per-server options?

We should get rid of `subservices` though. Those should be implemented as regular modules.
