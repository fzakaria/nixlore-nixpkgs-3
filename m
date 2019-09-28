From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.datatable: 0.8.0 -> 0.9.0
Date: Sat, 28 Sep 2019 22:06:54 +0000
Message-ID: <68716.c536229146@nixpkgs.nixlore.dev>
In-Reply-To: <68716@nixpkgs.nixlore.dev>
References: <68716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68716#issuecomment-536229146
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I briefly started looking into this since it still shows up as one of the "top" failures for 19.09 and can confirm that the version upgade solves the cause of the failure. I also gave the build a run on nixos and it works for me. I can't say much for the removing of the compiler monkeypatching for darwin though. We should bump this PR.
