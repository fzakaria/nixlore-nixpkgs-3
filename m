From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_3: init at 3.0.100
Date: Wed, 16 Oct 2019 12:01:28 +0000
Message-ID: <69392.c542666270@nixpkgs.nixlore.dev>
In-Reply-To: <69392@nixpkgs.nixlore.dev>
References: <69392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69392#issuecomment-542666270
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following issue when using dotnet-sdk_3 from this pull request:
https://github.com/dotnet/core-setup/issues/8511

I copied the dotnet installation folder, applied the proposed `sudo chmod -R u+w ` workaround to the copy and ran `dotnet build` again. It's actually building without errors after doing applying that change.
