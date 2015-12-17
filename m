From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Set `link_power_policy_management` default to "max_performance"
Date: Thu, 17 Dec 2015 15:19:52 +0000
Message-ID: <11767.c165481418@nixpkgs.nixlore.dev>
In-Reply-To: <11767@nixpkgs.nixlore.dev>
References: <11767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11767#issuecomment-165481418
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I wasn't able to find a bug report that wasn't a few years old (e.g.: https://bugzilla.kernel.org/show_bug.cgi?id=14543). Perhaps the `"max_performance"` default came out of one of these issues? Not clear to me.

I don't want to project my own difficulties onto the project, but I almost gave up running NixOS because of these failures. Even if it's an upstream bug, our current default, different than the kernel, is causing people problems.
