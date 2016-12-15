From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package request ] s4cmd
Date: Thu, 15 Dec 2016 11:21:59 +0000
Message-ID: <21115.c267304373@nixpkgs.nixlore.dev>
In-Reply-To: <21115@nixpkgs.nixlore.dev>
References: <21115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21115#issuecomment-267304373
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like it would be a simple package using `buildPythonApplication`, 
as `buildInputs`:  boto3 and pytz from pythonPackage has to be passed as dependencies.
