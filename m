From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mesos: 26.0 -> 27.1
Date: Fri, 26 Feb 2016 13:40:21 +0000
Message-ID: <13381.c189280601@nixpkgs.nixlore.dev>
In-Reply-To: <13381@nixpkgs.nixlore.dev>
References: <13381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13381#issuecomment-189280601
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, looks good now. Spark was failing on a checksum error of the source file but that really sounds like not my fault. I rebased on master to hope that it was fixed. This version fixes a bug with SSL on mesos that was causing the connection to be instantly closed, I am running this new package in production now!
