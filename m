From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: disable static libs
Date: Mon, 06 Mar 2017 09:01:14 +0000
Message-ID: <22726.c284338420@nixpkgs.nixlore.dev>
In-Reply-To: <22726@nixpkgs.nixlore.dev>
References: <22726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22726#issuecomment-284338420
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I didn't look in detail on implications of the change. My general consideration is that, if upstream builds static libs, there will be a consumer somewhere out in the wild. Having a feature disabled in the build could lead to potential confusion and this, in my mind, is not worth a smaller closure size. Having said that, I'm not directly using openblas, so I'm not personally opposing the change even if it to be merged as is.
