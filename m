From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.5.3.0 -> 4.0.1.0
Date: Tue, 05 Mar 2019 07:09:19 +0000
Message-ID: <54833.c469565712@nixpkgs.nixlore.dev>
In-Reply-To: <54833@nixpkgs.nixlore.dev>
References: <54833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54833#issuecomment-469565712
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacekookie Been thinking about this suggestion for a bit, at first I was "yes" but now leaning toward "no, but...".

My reasoning is: The emby project is not an open source project anymore. So an old version of emby won't fix issues/bugs/security problems of any kind in the open source version that they left behind. So I think the sensible thing would be to just mark it as an unfree license and then look for one of the emby forks (I think there should be at least one) and package that up as well. That gives people that use the open source emby a path to upgrade.
