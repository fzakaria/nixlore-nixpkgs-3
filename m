From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_3: init at 3.0.100
Date: Tue, 05 Nov 2019 11:23:39 +0000
Message-ID: <69392.c549781910@nixpkgs.nixlore.dev>
In-Reply-To: <69392@nixpkgs.nixlore.dev>
References: <69392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69392#issuecomment-549781910
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@juselius @jonringer  There is now a preview of 3.1 available. Can you please check if the issues are fixed?
See https://github.com/dotnet/core-setup/pull/8644 and https://devblogs.microsoft.com/dotnet/announcing-net-core-3-1-preview-2/

Another note:  Would it make sense to move common code to `generic.nix` and just set version for the different versions?
