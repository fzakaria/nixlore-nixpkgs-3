From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Apple SDK: bump to 10.12
Date: Thu, 10 May 2018 11:50:07 +0000
Message-ID: <37403.c388031577@nixpkgs.nixlore.dev>
In-Reply-To: <37403@nixpkgs.nixlore.dev>
References: <37403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37403#issuecomment-388031577
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually i see we are using `Libsystem-1226.10.1` for the headers and apple open source releases provides [1238.60.2](https://opensource.apple.com/source/Libsystem/Libsystem-1238.60.2/) on macOS 10.12 and [1252](https://opensource.apple.com/source/Libsystem/Libsystem-1252/) on macOS 10.13. Maybe we can give it another try with `Impure-CF`?
AFAIK CF-Releases are 3 macOS-Releases delayed, i wouldn't hope here anymore.
