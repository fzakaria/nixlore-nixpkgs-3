From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdirsyncer: fix build
Date: Sat, 01 Dec 2018 22:58:41 +0000
Message-ID: <51349.c443465469@nixpkgs.nixlore.dev>
In-Reply-To: <51349@nixpkgs.nixlore.dev>
References: <51349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51349#issuecomment-443465469
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to patch the failure. Otherwise its likely we will forget to re-enable the tests in the future.
