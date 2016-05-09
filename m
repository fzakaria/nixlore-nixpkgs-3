From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: support installing wheels
Date: Mon, 09 May 2016 16:38:45 +0000
Message-ID: <15010.c217918082@nixpkgs.nixlore.dev>
In-Reply-To: <15010@nixpkgs.nixlore.dev>
References: <15010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15010#issuecomment-217918082
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens obviously I picked the wrong commit. This is the right one 3c0dc7a7c7d581fc54ad4d87af746db9eefc57e0
It works exactly as other packages, all you need to add is `format = "wheel"`.
