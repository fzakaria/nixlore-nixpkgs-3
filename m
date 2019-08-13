From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: Add centos mirror
Date: Tue, 13 Aug 2019 20:17:58 +0000
Message-ID: <66537.r274530931@nixpkgs.nixlore.dev>
In-Reply-To: <66537@nixpkgs.nixlore.dev>
References: <66537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66537#pullrequestreview-274530931
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This should be okay. They do separate by centos version on http://mirror.centos.org, but not on any of the mirrors listed on their website https://www.centos.org/download/mirrors/ .

We could also drop couple mirrors in the list like
http://ftp.ussg.iu.edu/linux/centos/
http://centos.uib.no/

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
