From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.1.0 -> 1.1.2
Date: Mon, 12 Nov 2018 07:15:06 +0000
Message-ID: <50226.c437779946@nixpkgs.nixlore.dev>
In-Reply-To: <50226@nixpkgs.nixlore.dev>
References: <50226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50226#issuecomment-437779946
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also added a NixOS test that does a very small transcoding test. This catches problems with transcoding, such as the one fixed by the first commit.
