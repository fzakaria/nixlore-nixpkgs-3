From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_13: 1.13.8 -> 1.13.11, stop setting GOPATH
Date: Sat, 16 May 2020 00:33:33 +0000
Message-ID: <87913.c629561020@nixpkgs.nixlore.dev>
In-Reply-To: <87913@nixpkgs.nixlore.dev>
References: <87913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87913#issuecomment-629561020
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When staging merges to master go_1_13 will break as it was readded after the hook was deleted.
