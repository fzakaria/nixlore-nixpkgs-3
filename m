From: "janvorli" <janvorli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix CoreCLR
Date: Thu, 05 Oct 2017 19:38:11 +0000
Message-ID: <25498.c334570220@nixpkgs.nixlore.dev>
In-Reply-To: <25498@nixpkgs.nixlore.dev>
References: <25498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25498#issuecomment-334570220
X-GitHub-Login: janvorli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kuznero I have thought you are just trying to build coreclr repo by itself, but now looking back at the discussion, I guess you are trying to use the source_build repo, right? If that's the case, I would recommend to wait a bit since there is now ongoing effort to remove patches that the build from sources applies to various repos it builds and make it all sustainable w.r.t. changes in the repos it includes in the build. You can also help with this effort if you want. @weshaggard and @eerhardt are driving that.
