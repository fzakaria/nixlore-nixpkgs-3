From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_grsec.kernelHeaders: fix build
Date: Fri, 08 Apr 2016 12:53:02 +0000
Message-ID: <14530.c207421138@nixpkgs.nixlore.dev>
In-Reply-To: <14530@nixpkgs.nixlore.dev>
References: <14530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14530#issuecomment-207421138
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if there is even much reason to have `linuxPackages_<ver>.kernelHeaders`? I see it's only used by `klibc` which itself seems pretty obsolete to me (last update in 2012) and `klibc` itself is used only by `v86d` which claims it could compile against glibc just as well...
