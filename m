From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: update to 1.1.1, simplify a lot
Date: Thu, 04 Dec 2014 16:34:52 +0000
Message-ID: <5221.c65660144@nixpkgs.nixlore.dev>
In-Reply-To: <5221@nixpkgs.nixlore.dev>
References: <5221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5221#issuecomment-65660144
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice Can you also check that updated expression works for you, i've only tested it with running python on mesos cluster, but tools like spark-shell spark-submit and others seems to work fine. Also starting master and workers using spark-class works just fine.
