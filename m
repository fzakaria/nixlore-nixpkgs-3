From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eclipse: how to pass -javaagent
Date: Tue, 17 Apr 2018 06:33:13 +0000
Message-ID: <39015.c381863463@nixpkgs.nixlore.dev>
In-Reply-To: <39015@nixpkgs.nixlore.dev>
References: <39015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39015#issuecomment-381863463
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It just does nothing. It seems to ignore completely the jvmArgs. After reading the author's comment from this [issue](https://github.com/rzwitserloot/lombok/issues/1650), I thought that using `jvmArgs` would not work.
