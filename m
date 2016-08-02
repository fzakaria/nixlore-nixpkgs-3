From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hfsevents: fix build
Date: Tue, 02 Aug 2016 09:30:50 +0000
Message-ID: <17046.c236852882@nixpkgs.nixlore.dev>
In-Reply-To: <17046@nixpkgs.nixlore.dev>
References: <17046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17046#issuecomment-236852882
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had to manually add Cocoa to `fsnotify` to make it build on OSX on master - This should have been fixed by now by the changes discussed above, no?
