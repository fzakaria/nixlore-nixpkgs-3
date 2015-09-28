From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make virtualisation.docker.storageDriver optional
Date: Mon, 28 Sep 2015 08:15:07 +0000
Message-ID: <10100.c143670146@nixpkgs.nixlore.dev>
In-Reply-To: <10100@nixpkgs.nixlore.dev>
References: <10100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10100#issuecomment-143670146
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor it is a problem, if you have a database or something like that on a container filesystem.

Or we just require the user the specify the storage driver, as is now, perhaps with an assertion which is more user-friendly.
