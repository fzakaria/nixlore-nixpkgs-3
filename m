From: "aespinosa" <aespinosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hadoop: add hadoop module (hdfs, yarn)
Date: Sat, 02 Jun 2018 03:07:18 +0000
Message-ID: <41381.c394053301@nixpkgs.nixlore.dev>
In-Reply-To: <41381@nixpkgs.nixlore.dev>
References: <41381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41381#issuecomment-394053301
X-GitHub-Login: aespinosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just realized that the NixOS tests only works in Hadoop 3.0 onwards. I originally cherry-picked this PR from #40712 (which is Hadoop 3.1.0)

Hadoop 3.0.0 changed the default ports in HDFS and YARN.
