From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curl fails with "curl: (7) Failed to connect to ... port 80: Connection refused"
Date: Tue, 28 Apr 2015 07:54:13 +0000
Message-ID: <7586.c96966097@nixpkgs.nixlore.dev>
In-Reply-To: <7586@nixpkgs.nixlore.dev>
References: <7586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7586#issuecomment-96966097
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed it in e1c65ddfe11c8070dda00a66f2b4ae45bbddb0bc. I am not sure how you could pass the option to nixos-rebuild, but picking this commit should work.
