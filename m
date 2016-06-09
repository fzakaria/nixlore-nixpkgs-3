From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] io: 2013.12.04 -> 2015.11.11
Date: Thu, 09 Jun 2016 11:06:18 +0000
Message-ID: <16061.c224864360@nixpkgs.nixlore.dev>
In-Reply-To: <16061@nixpkgs.nixlore.dev>
References: <16061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16061#issuecomment-224864360
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vrthra I think we can merge this anyway. You could specify an empty `meta.hydraPlatforms` to make explicit that there's no point in trying to build it on the build farm, until the problem is resolved.
