From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flex_2_6_1: delete in favor of flex 2.6.4
Date: Tue, 13 Nov 2018 05:40:44 +0000
Message-ID: <50292.c438143893@nixpkgs.nixlore.dev>
In-Reply-To: <50292@nixpkgs.nixlore.dev>
References: <50292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50292#issuecomment-438143893
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you show how `collectd` needs `flex_2_6_1`? `collectd` 5.8.1 from [the archive](https://github.com/collectd/collectd/archive/collectd-5.8.1.tar.gz) (without generated files) seems to build fine with `flex`.
