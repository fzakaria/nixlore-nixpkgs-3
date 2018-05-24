From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.clustershell: init at 1.8
Date: Thu, 24 May 2018 06:11:20 +0000
Message-ID: <40959.c391600070@nixpkgs.nixlore.dev>
In-Reply-To: <40959@nixpkgs.nixlore.dev>
References: <40959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40959#issuecomment-391600070
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! 
@FRidh the package has about 900 unit tests and a significant number of them tries to open network connections (https://github.com/cea-hpc/clustershell/blob/master/README.md#test-suite). I will try to figure out which tests to disable.
