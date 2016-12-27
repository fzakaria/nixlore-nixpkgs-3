From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: skip failing test on darwin
Date: Tue, 27 Dec 2016 17:02:44 +0000
Message-ID: <21437.c269352901@nixpkgs.nixlore.dev>
In-Reply-To: <21437@nixpkgs.nixlore.dev>
References: <21437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21437#issuecomment-269352901
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added additional skips for py3k+darwin. I will try to investigate failures a bit and file reports. is there a way to enter a shell before the check phase begins, for debugging purposes?
