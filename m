From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rox-filer: init at 2.11
Date: Fri, 02 Dec 2016 20:55:30 +0000
Message-ID: <17650.c264560306@nixpkgs.nixlore.dev>
In-Reply-To: <17650@nixpkgs.nixlore.dev>
References: <17650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17650#issuecomment-264560306
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm using **nix.useSandbox** on NixOS, since it has been renamed from **nix.useChroot** and I don't have any problems with my own implementation here #20854 .

I'm also wondering how to proceed with two same packages trying to get into the master. @aklt it would be best if we can merge both of our packages into one.
