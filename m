From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Kafka and c libraries for kafka and zookeeper
Date: Thu, 19 Mar 2015 10:55:24 +0000
Message-ID: <6121.c83504410@nixpkgs.nixlore.dev>
In-Reply-To: <6121@nixpkgs.nixlore.dev>
References: <6121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6121#issuecomment-83504410
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reverted only the commit that added kafka in 80d8d1fc276cd6a075b28e89f75f141bc6770b7f, as it already existed together with a nixos service.
