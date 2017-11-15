From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk can't install on macOS
Date: Wed, 15 Nov 2017 11:41:11 +0000
Message-ID: <31679.c344567974@nixpkgs.nixlore.dev>
In-Reply-To: <31679@nixpkgs.nixlore.dev>
References: <31679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31679#issuecomment-344567974
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about 
1) making it optional and off by default
2) installing it with the `google-compute-engine` dependency when building a GCE image

I think this is the best solution.
