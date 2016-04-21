From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Thu, 21 Apr 2016 17:57:47 +0000
Message-ID: <14697.c213038876@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-213038876
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there some way to get glibc to depend on sssd, so I can copy the libnss_sss.so file into the glibc folder, without causing infinite recursion? sssd depends on glibc, but glibc needs libnss_sss.so from sssd...
