From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Fri, 09 Nov 2018 17:23:46 +0000
Message-ID: <49866.r173510786@nixpkgs.nixlore.dev>
In-Reply-To: <49866@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#pullrequestreview-173510786
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Biggest thing to note regarding maintaining only one version is that every other major ceph release is a LTS release. This means that all security fixes get backported to that release until the next LTS release. So there is an argument for having 1 LTS package and one "current" package for ceph, but as they are going through some changes with the build-env and such, to make it much easier to package and maintain, just having one release atm makes sense.
