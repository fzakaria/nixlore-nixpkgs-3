From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow build is broken on master
Date: Sat, 09 Nov 2019 14:54:11 +0000
Message-ID: <71578.c552107498@nixpkgs.nixlore.dev>
In-Reply-To: <71578@nixpkgs.nixlore.dev>
References: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578#issuecomment-552107498
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try this and check the runpaths.
By the way, why does the package put nvidia_x11 into buildInputs? That seems wrong to me. No package should depend on nvidia_x11, it's up to users to select which version of the driver to use in the system configuration.
