From: "101100" <101100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: add framework doc
Date: Tue, 11 Feb 2020 03:27:37 +0000
Message-ID: <78719.c584464448@nixpkgs.nixlore.dev>
In-Reply-To: <78719@nixpkgs.nixlore.dev>
References: <78719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78719#issuecomment-584464448
X-GitHub-Login: 101100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I just want to have dotnet installed at the OS level on my development machine, this documentation does not make it clear what to do.  I'm assuming that this whole section can go in `environment.systemPackages`, but the documentation is not clear on it...


```
(with dotnetCorePackages; combinePackages [
      sdk_3_1
      sdk_3_0
      sdk_2_1
    ])
```
