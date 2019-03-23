From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anbox: Prevent eval failure on non-existent arches
Date: Sat, 23 Mar 2019 07:36:49 +0000
Message-ID: <58150.c475848004@nixpkgs.nixlore.dev>
In-Reply-To: <58150@nixpkgs.nixlore.dev>
References: <58150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58150#issuecomment-475848004
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth It's a good addition, but it's not sufficient to prevent eval failures in all the meta checks during CI, I'm afraid, due to the way the passthru is handled. Added.
