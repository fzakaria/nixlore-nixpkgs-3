From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update datadog to 5.7.4
Date: Thu, 12 May 2016 07:31:25 +0000
Message-ID: <15400.c218681254@nixpkgs.nixlore.dev>
In-Reply-To: <15400@nixpkgs.nixlore.dev>
References: <15400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15400#issuecomment-218681254
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a good reason `buildPythonPackage` is not used? Because dd-agent seems installable with setuptools. 

Aside from the use of GitHub for all repositories this seems good to me.
